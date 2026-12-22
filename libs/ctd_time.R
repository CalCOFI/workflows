# CTD clock corrections (ingest_calcofi_ctd-cast.qmd, § Convert Local Clock Times to UTC).
#
# On the cruises of metadata/calcofi/ctd-cast/ctd_time_offset_evidence.csv the provider's
# `Date_Time_UTC` is the ship computer's local clock (questions.csv Q58). Every other dataset is in
# UTC, so `hours_added` converts them (Ben Best, 2026-12-22).

#' Add each listed cruise's clock offset to `ctd_cast.datetime_start_utc`
#'
#' Stops, changing nothing, unless every listed cruise is present and its earliest cast still reads
#' as it did when the offset was measured (`first_cast_as_read`): a file re-issued in true UTC must
#' retire its row, never be shifted a second time. Call it once per build of `ctd_cast`.
#'
#' @param con DuckDB connection holding `ctd_cast` (`cruise_key`, `datetime_start_utc`).
#' @param offsets data frame with `cruise_key`, `hours_added`, `first_cast_as_read` (UTC POSIXct).
#' @return data frame: per cruise, the first time before and after, and the rows shifted.
convert_ctd_clock_to_utc <- function(con, offsets) {
  stopifnot(
    all(c("cruise_key", "hours_added", "first_cast_as_read") %in% names(offsets)),
    "one offset per cruise" = !anyDuplicated(offsets$cruise_key),
    "offsets are whole hours" = all(offsets$hours_added == round(offsets$hours_added)))
  o <- data.frame(cruise_key = offsets$cruise_key, hours_added = as.integer(offsets$hours_added),
                  first_expected = format(offsets$first_cast_as_read, "%Y-%m-%d %H:%M:%S", tz = "UTC"))
  DBI::dbWriteTable(con, "_clock", o, overwrite = TRUE)
  on.exit(DBI::dbExecute(con, "DROP TABLE IF EXISTS _clock"))
  d <- DBI::dbGetQuery(con, "
    SELECT k.cruise_key, k.hours_added, count(c.cruise_key) AS n_rows,
           strftime(min(CAST(c.datetime_start_utc AS TIMESTAMP)), '%Y-%m-%d %H:%M:%S') AS first_as_read,
           k.first_expected
    FROM _clock k LEFT JOIN ctd_cast c USING (cruise_key) GROUP BY ALL ORDER BY 1")
  bad <- d[is.na(d$first_as_read) | d$first_as_read != d$first_expected, ]
  if (nrow(bad))
    stop("CTD clock offsets no longer fit the files (re-issued?): ",
         paste0(bad$cruise_key, " first cast ", bad$first_as_read, ", expected ",
                bad$first_expected, collapse = "; "),
         ". Re-measure or retire the row in ctd_time_offset_evidence.csv.", call. = FALSE)
  DBI::dbExecute(con, "
    UPDATE ctd_cast c SET datetime_start_utc = c.datetime_start_utc + to_hours(k.hours_added)
    FROM _clock k WHERE c.cruise_key = k.cruise_key")
  d$first_utc <- format(as.POSIXct(d$first_as_read, tz = "UTC") + 3600 * d$hours_added,
                        "%Y-%m-%d %H:%M:%S", tz = "UTC")
  d
}
