#!/usr/bin/env Rscript
# build_methods_placeholders.R — write the first METHODS.md of every dataset that has none
#
# Decision of the 2026-12-17 call: a short methods section per dataset, in every download zip,
# written with its provider. The file is `metadata/{provider}/{dataset}/METHODS.md`, beside the
# dataset's other provider-editable files, and once written it is the record: this script only
# CREATES a missing file, never rewrites one (a provider's text is never overwritten).
#
# The skeleton is calcofi4db::methods_skeleton(): eight fixed sections, each filled only from
# what the dataset's dataset_meta.yml already states (with the field cited), else the literal line
# "_To be written by the data provider._". EXTRA below holds the few facts a provider stated
# elsewhere, each with its source; add to it only with a source.
#
#   Rscript scripts/build_methods_placeholders.R            # list what would be written
#   Rscript scripts/build_methods_placeholders.R --execute  # write the missing files
#
# CALCOFI4DB_DIR=<checkout> load_all()s a development calcofi4db (>= 4.46.0).

librarian::shelf(here, yaml, quiet = TRUE)
pkg_dir <- Sys.getenv("CALCOFI4DB_DIR", "")
if (nzchar(pkg_dir)) devtools::load_all(pkg_dir, quiet = TRUE) else library(calcofi4db)
stopifnot("calcofi4db >= 4.46.0 (methods_skeleton) is required" = exists("methods_skeleton"))
execute <- "--execute" %in% commandArgs(TRUE)

# facts a provider stated outside dataset_meta.yml, by dataset and section; each names its source
EXTRA <- list(
  calcofi_bottle = list(
    "Changes over time" = paste(
      "1949-1992: bottle samples only. From 1993, when CTDs came into use, the CTD's sensor",
      "values averaged over the 4 seconds around each bottle's closure are recorded with the",
      "bottle, for calibration.",
      "_Source: feedback on calcofi.io, CalCOFI/CalCOFI.github.io issue #69 (2026-12-17)._")))

qmds <- list.files(here(), pattern = "^ingest_.*\\.qmd$", full.names = TRUE)
rows <- list()
for (q in qmds) {
  cc <- read_calcofi_meta(q)
  if (is.null(cc) || is.null(cc$provider) || is.null(cc$dataset)) next   # ingest_spatial, ships
  key  <- paste0(cc$provider, "_", cc$dataset)
  side <- file.path(here("metadata"), cc$provider, cc$dataset, "dataset_meta.yml")
  path <- dataset_methods_path(key, here("metadata"))
  if (file.exists(path)) { rows[[key]] <- data.frame(dataset_key = key, action = "exists"); next }
  meta <- if (file.exists(side)) yaml::read_yaml(side) else list()
  txt  <- methods_skeleton(key, meta, extra = EXTRA[[key]] %||% list(),
                           sidecar = sprintf("metadata/%s/%s/dataset_meta.yml", cc$provider, cc$dataset))
  if (execute) {
    dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
    con <- file(path, open = "wb"); writeBin(charToRaw(enc2utf8(txt)), con); close(con)
  }
  rows[[key]] <- data.frame(dataset_key = key, action = if (execute) "written" else "would write")
}
res <- do.call(rbind, rows)
ck  <- check_dataset_methods(res$dataset_key, here("metadata"))
res <- merge(res, ck[, c("dataset_key", "sections", "unwritten", "ok")], by = "dataset_key")
print(res, row.names = FALSE)
cat(sprintf("\n%d dataset(s) with an ingest notebook; %d METHODS.md %s; %d of %d with every section\n",
            nrow(res), sum(res$action != "exists"), if (execute) "written" else "to write (dry run: --execute)",
            sum(res$ok), nrow(res)))
