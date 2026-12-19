# libs/download_swfsc_ichthyo.R
# -----------------------------------------------------------------------------
# Reproducible acquisition of SWFSC's ichthyoplankton export as two schemas,
# `dbo/` (processed: sorted, the tables ingest_swfsc_ichthyo.qmd counts) and
# `stg/` (unprocessed: Cruise, Station, Tow, Net of events not yet sorted).
#
# Source: the provider folder `data-public/swfsc/ichthyo/` of the CalCOFI Data
# Folder (Shared Drive root 1KYo8-WiWpdYcvHU8CBPvPhJdJdOym0oW; Ed Weber's own
# link to it is folder 1HVNp7_sEmcmanb1S-Z1A2o17Oxq6ex8T). Ed Weber (SWFSC)
# dumped `dbo/` and `stg/` there on 2026-12-07 and replaced both on 2026-12-19
# ("in stg means not sorted"). The flat files beside them in the folder root
# are the 2026-10-14 export the released ingest still reads.
#
# Mirror: scripts/sync_gdrive_to_gcs.sh copies the whole folder nightly to
# gs://calcofi-files-public/_sync/swfsc/ichthyo/{dbo,stg}/, where the other
# sources mirror; check_swfsc_ichthyo_mirror() asserts the mirror carries the
# same bytes (md5) as Drive.
#
# Nothing is written in Drive (never unzip or write in Drive: it evicts files to
# empty placeholders and mints conflict copies). Files are copied byte for byte
# with rclone into `out_dir/{dbo,stg}/` (the mini's plain-folder copy of the
# provider folder under dir_data, or a private scratch folder for an analysis),
# each copy is checked against the Drive md5, and
# `out_dir/_manifest/export_manifest.csv` (in a folder of its own, so a reader of
# `*.csv` in out_dir never takes it for a table) records schema, table, bytes,
# md5, the Drive modified time, the Drive file id, the header and the time of
# the fetch.
#
# usage (the Mac mini, where dir_data is a plain folder, not a Drive mount; on the
# laptop the Drive folder already is dir_data and nothing needs fetching):
#   source ~/.config/calcofi/env.sh
#   Rscript -e 'source("libs/ingest.R"); source("libs/download_swfsc_ichthyo.R");
#     m <- fetch_swfsc_ichthyo_export(file.path(dir_data, "swfsc/ichthyo"));
#     stopifnot(all(check_swfsc_ichthyo_mirror(m)$in_mirror))'
# ingest_swfsc_ichthyo.qmd then reads {dir_data}/swfsc/ichthyo/dbo/ (+ stg/Cruise.csv).

# tables each schema is expected to hold (the 2026-12-07 and 2026-12-19 dumps)
SWFSC_ICHTHYO_TABLES <- list(
  dbo = c(
    "Cruise", "Cufes", "EggStage", "Eggs", "Fish", "Inverts", "Larvae",
    "LarvaeMeasured", "Net", "PreservativeLookup", "ShipLookup", "Species",
    "SpeciesItisLookup", "SpeciesWormsLookup", "Station", "Tow", "TowTypeLookup"),
  stg = c("Cruise", "Net", "Station", "Tow"))

SWFSC_ICHTHYO_DRIVE <- "gdrive-calcofi:data-public/swfsc/ichthyo"
SWFSC_ICHTHYO_GCS   <- "gs://calcofi-files-public/_sync/swfsc/ichthyo"

# run rclone and return stdout; stop with its stderr on failure
.rclone <- function(args) {
  out <- suppressWarnings(system2("rclone", args, stdout = TRUE, stderr = TRUE))
  st  <- attr(out, "status")
  if (!is.null(st) && st != 0)
    stop("rclone ", paste(args, collapse = " "), " failed:\n",
         paste(out, collapse = "\n"), call. = FALSE)
  out
}

#' List one schema folder of the SWFSC export on Drive
#'
#' @param schema  "dbo" or "stg"
#' @param remote  rclone path of the provider folder
#' @return tibble: schema, table, file, bytes, md5, modified (POSIXct UTC), drive_id
list_swfsc_ichthyo_export <- function(schema = c("dbo", "stg"), remote = SWFSC_ICHTHYO_DRIVE) {
  schema <- match.arg(schema)
  js <- jsonlite::fromJSON(paste(
    .rclone(c("lsjson", "--hash", "--hash-type", "md5", "--files-only",
              shQuote(file.path(remote, schema)))), collapse = "\n"))
  stopifnot("the schema folder is empty or missing on Drive" = NROW(js) > 0)
  tibble::tibble(
    schema   = schema,
    table    = sub("\\.csv$", "", js$Name),
    file     = js$Name,
    bytes    = as.numeric(js$Size),
    md5      = js$Hashes$md5,
    modified = as.POSIXct(js$ModTime, format = "%Y-%m-%dT%H:%M:%OS", tz = "UTC"),
    drive_id = js$ID)
}

#' Fetch the SWFSC dbo/ and stg/ export into a local folder
#'
#' @param out_dir   local folder; gets `dbo/`, `stg/` and `_manifest/export_manifest.csv`
#' @param remote    rclone path of the provider folder on Drive
#' @param schemas   schemas to fetch
#' @param verbose   print one line per schema
#' @return the manifest tibble (also written to `out_dir/_manifest/export_manifest.csv`)
fetch_swfsc_ichthyo_export <- function(
    out_dir,
    remote  = SWFSC_ICHTHYO_DRIVE,
    schemas = c("dbo", "stg"),
    verbose = TRUE) {
  out_dir <- path.expand(out_dir)
  # never write into a Drive mount (on the laptop dir_data IS the Drive folder,
  # which already holds the export; on the mini dir_data is a plain folder)
  real_parent <- normalizePath(dirname(out_dir), mustWork = FALSE)
  if (grepl("CloudStorage|GoogleDrive", real_parent))
    stop("out_dir is inside a Google Drive mount (", real_parent, "): the provider ",
         "folder there already holds the export; fetch only into a plain folder", call. = FALSE)
  fetched <- format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
  m <- lapply(schemas, function(sch) {
    lst <- list_swfsc_ichthyo_export(sch, remote)
    missing <- setdiff(SWFSC_ICHTHYO_TABLES[[sch]], lst$table)
    extra   <- setdiff(lst$table, SWFSC_ICHTHYO_TABLES[[sch]])
    if (length(missing))
      stop(sch, "/ lacks table(s) ", paste(missing, collapse = ", "), call. = FALSE)
    if (length(extra))
      warning(sch, "/ has new table(s) ", paste(extra, collapse = ", "),
              " (fetched, not yet read by the ingest)", call. = FALSE)
    stopifnot("an export file on Drive is empty (a placeholder?)" = all(lst$bytes > 0))

    dest <- file.path(out_dir, sch)
    dir.create(dest, recursive = TRUE, showWarnings = FALSE)
    # --checksum: re-copy only what differs by md5; Drive keeps the modified time
    .rclone(c("copy", "--checksum", "--include", shQuote("*.csv"),
              shQuote(file.path(remote, sch)), shQuote(dest)))

    lst$path      <- file.path(dest, lst$file)
    lst$md5_local <- unname(tools::md5sum(lst$path))
    bad <- lst$file[lst$md5_local != lst$md5]
    if (length(bad))
      stop("local copy differs from Drive (md5) for ", sch, "/",
           paste(bad, collapse = ", "), call. = FALSE)
    lst$header <- vapply(lst$path, function(p)
      paste(names(readr::read_csv(p, n_max = 0, show_col_types = FALSE)), collapse = "|"),
      character(1))
    if (verbose)
      message(sprintf("%s/: %d files, %s bytes, last modified %s UTC",
                      sch, nrow(lst), format(sum(lst$bytes), big.mark = ","),
                      format(max(lst$modified), "%Y-%m-%d %H:%M")))
    lst
  })
  m <- dplyr::bind_rows(m) |>
    dplyr::mutate(fetched = fetched, path = sub(paste0("^", out_dir, "/"), "", path)) |>
    dplyr::select(schema, table, file, bytes, md5, modified, drive_id, header, fetched, path) |>
    dplyr::arrange(schema, table)
  dir.create(file.path(out_dir, "_manifest"), showWarnings = FALSE)
  readr::write_csv(m, file.path(out_dir, "_manifest", "export_manifest.csv"), na = "")
  m
}

#' Assert the GCS _sync mirror holds the same bytes as Drive
#'
#' @param manifest  tibble from fetch_swfsc_ichthyo_export() (schema, file, md5)
#' @param gcs       GCS prefix of the mirror
#' @return the manifest with `md5_gcs` and `in_mirror` (TRUE when md5 matches)
check_swfsc_ichthyo_mirror <- function(manifest, gcs = SWFSC_ICHTHYO_GCS) {
  stopifnot("gcloud is not on PATH (source ~/.config/calcofi/env.sh)" = nzchar(Sys.which("gcloud")))
  manifest$md5_gcs <- vapply(seq_len(nrow(manifest)), function(i) {
    uri <- file.path(gcs, manifest$schema[i], manifest$file[i])
    out <- suppressWarnings(system2(
      "gcloud", c("storage", "objects", "describe", shQuote(uri),
                  shQuote("--format=value(md5_hash)")), stdout = TRUE, stderr = FALSE))
    if (!length(out) || !nzchar(out[1])) return(NA_character_)
    # GCS reports md5 base64-encoded
    paste(sprintf("%02x", as.integer(jsonlite::base64_dec(out[1]))), collapse = "")
  }, character(1))
  manifest$in_mirror <- !is.na(manifest$md5_gcs) & manifest$md5_gcs == manifest$md5
  manifest
}
