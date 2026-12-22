# CTD flag inheritance (ingest_calcofi_ctd-cast.qmd, § Inherit Flags Into Sigma-Theta).
#
# A provider's quality flag outranks everything we derive (CLAUDE.md, measurement-bounds skill):
# a value computed from a temperature or salinity the provider flags 8 (questionable) or 9 (bad)
# is not good because its own flag column is blank. The 2026 processing software flags
# SigThetaTS1Q / SigThetaTS2Q less often than the Temp / Salt flags they derive from (2607 casts
# 1U, 5D, 6U: Temp2Q 9, SigThetaTS2Q blank; 4,947 such bins on 22 cruises in v2026.10.19), and
# sigma_theta_ave and the mixed-layer depths read only the sigma flags.
#
# inherit_sensor_flags() writes the sensor's 8/9 onto the derived series wherever the derived row
# has no 8/9 of its own (the provider's own 8/9 is kept; any other code is replaced), counting
# 9 over 8 when both sensors are flagged ('9' sorts above '8', so max() of the text codes is enough
# and a 'nan' code is never cast). count_uninherited_flags() is the assertion: derived rows
# whose sensor is flagged 8/9 and which are not.
#
# `raw_flags` (Betty Huang's download audit, 2026-12-16, item 17): the long table holds a row only
# where the sensor has a VALUE, so a sensor the provider blanked AND flagged left no row to carry
# its flag. On 0511NH cast 066d, 44-87 m, Temp2 and Salt2 are NaN with Temp2Q / Salt2Q 9 while
# SigThetaTS2 is still written and unflagged, so sigma_theta_2 entered sigma_theta_ave (85 m:
# 26.223 against 25.738 from sensor 1). `raw_flags` names a relation of the provider's flags read
# straight off the source flag columns (ctd_cast_uuid, depth_m, measurement_type,
# measurement_qual), whatever the value; its 8/9 count exactly as a flagged row of `tbl` does.

# SQL fragment: a quality code as '8' / '9' text with a trailing '.0' removed
.ctd_q_norm <- function(col) glue::glue("regexp_replace(CAST({col} AS VARCHAR), '\\.0+$', '')")

# the 8/9 flags of the `from` sensors per (cast, bin), the highest code (9 over 8), from the long
# table and, when given, from the provider's raw flag relation
.ctd_flag_src <- function(from, tbl, raw_flags = NULL) {
  q        <- .ctd_q_norm("measurement_qual")
  from_sql <- paste0("'", from, "'", collapse = ", ")
  one <- function(rel) glue::glue("
    SELECT ctd_cast_uuid, depth_m, {q} AS code FROM {rel}
    WHERE measurement_type IN ({from_sql}) AND {q} IN ('8', '9')")
  rels <- c(one(tbl), if (!is.null(raw_flags)) one(raw_flags))
  glue::glue("
    SELECT ctd_cast_uuid, depth_m, max(code) AS code
    FROM ({paste(rels, collapse = ' UNION ALL ')})
    GROUP BY ctd_cast_uuid, depth_m")
}

#' Write a sensor's 8/9 flag onto the series derived from it
#'
#' @param con DuckDB connection holding `tbl` (`ctd_cast_uuid`, `depth_m`, `measurement_type`,
#'   `measurement_qual`).
#' @param derived the derived `measurement_type`, e.g. `"sigma_theta_2"`.
#' @param from the `measurement_type`s it is computed from, e.g. `c("temperature_2", "salinity_2")`.
#' @param tbl the long measurement table.
#' @param raw_flags optional relation (a table name, or a parenthesised query) of the provider's
#'   flags off the source flag columns, with `ctd_cast_uuid`, `depth_m`, `measurement_type`,
#'   `measurement_qual`, one row per scan whatever its value; its 8/9 count too.
#' @return the number of `derived` rows newly flagged.
inherit_sensor_flags <- function(con, derived, from, tbl = "ctd_measurement", raw_flags = NULL) {
  stopifnot(is.character(derived), length(derived) == 1, is.character(from), length(from) >= 1)
  src <- .ctd_flag_src(from, tbl, raw_flags)
  own_flagged <- glue::glue("COALESCE({.ctd_q_norm('m.measurement_qual')} IN ('8', '9'), FALSE)")
  n <- DBI::dbGetQuery(con, glue::glue("
    SELECT count(*) AS n FROM {tbl} m JOIN ({src}) f
      ON m.ctd_cast_uuid = f.ctd_cast_uuid AND m.depth_m = f.depth_m
    WHERE m.measurement_type = '{derived}' AND NOT {own_flagged}"))$n
  DBI::dbExecute(con, glue::glue("
    UPDATE {tbl} m SET measurement_qual = f.code
    FROM ({src}) f
    WHERE m.measurement_type = '{derived}' AND m.ctd_cast_uuid = f.ctd_cast_uuid
      AND m.depth_m = f.depth_m AND NOT {own_flagged}"))
  as.integer(n)
}

#' Derived rows whose sensor is flagged 8/9 and which are not (must be 0)
#' @inheritParams inherit_sensor_flags
count_uninherited_flags <- function(con, derived, from, tbl = "ctd_measurement", raw_flags = NULL) {
  src <- .ctd_flag_src(from, tbl, raw_flags)
  own_flagged <- glue::glue("COALESCE({.ctd_q_norm('m.measurement_qual')} IN ('8', '9'), FALSE)")
  as.integer(DBI::dbGetQuery(con, glue::glue("
    SELECT count(*) AS n FROM {tbl} m JOIN ({src}) f
      ON m.ctd_cast_uuid = f.ctd_cast_uuid AND m.depth_m = f.depth_m
    WHERE m.measurement_type = '{derived}' AND NOT {own_flagged}"))$n)
}

#' Apply the committed flag overrides (metadata/calcofi/ctd-cast/flag_overrides.csv)
#'
#' Writes each override's `qual_code` onto the `ctd_measurement` rows it names: cruise, cast-number
#' range, direction (`D`, `U` or `*`), measurement type and, when given, an inclusive depth range (a
#' missing `depth_min_m` / `depth_max_m` is unbounded). Leaves the matched rows in the temp table
#' `_override_hits` for the caller's report.
#'
#' @param con DuckDB connection holding `ctd_cast` and `ctd_measurement`.
#' @param overrides data frame of the registry's rows.
#' @return the number of matched rows, invisibly.
apply_flag_overrides <- function(con, overrides) {
  need <- c("cruise_key", "cast_min", "cast_max", "cast_dir", "depth_min_m", "depth_max_m",
            "measurement_type", "qual_code")
  stopifnot("flag_overrides.csv lacks a column" = all(need %in% names(overrides)))
  DBI::dbWriteTable(con, "_flag_overrides", as.data.frame(overrides)[need], overwrite = TRUE)
  on.exit(DBI::dbExecute(con, "DROP TABLE IF EXISTS _flag_overrides"))
  DBI::dbExecute(con, "
    CREATE OR REPLACE TEMP TABLE _override_hits AS
    SELECT o.*, c.cast_key, m.ctd_cast_uuid, m.depth_m
    FROM _flag_overrides o
    JOIN ctd_cast c
      ON c.cruise_key = o.cruise_key
     AND (o.cast_dir = '*' OR c.cast_dir = o.cast_dir)
     AND TRY_CAST(regexp_extract(c.cast_key, '_([0-9]{3})', 1) AS INTEGER)
           BETWEEN o.cast_min AND o.cast_max
    JOIN ctd_measurement m
      ON m.ctd_cast_uuid = c.ctd_cast_uuid AND m.measurement_type = o.measurement_type
     AND (o.depth_min_m IS NULL OR m.depth_m >= o.depth_min_m)
     AND (o.depth_max_m IS NULL OR m.depth_m <= o.depth_max_m)")
  DBI::dbExecute(con, "
    UPDATE ctd_measurement m SET measurement_qual = h.qual_code
    FROM _override_hits h
    WHERE m.ctd_cast_uuid = h.ctd_cast_uuid AND m.depth_m = h.depth_m
      AND m.measurement_type = h.measurement_type")
  invisible(DBI::dbGetQuery(con, "SELECT count(*) AS n FROM _override_hits")$n)
}
