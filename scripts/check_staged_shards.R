#!/usr/bin/env Rscript
# check_staged_shards.R: is every change that merged actually in the bytes a release will read?
#
#   Rscript scripts/check_staged_shards.R          # report; exit 1 on any finding
#
# 1. stale bytes: each staged table's row count against its committed manifest.json. A manifest
#    committed from another checkout makes write_parquet_outputs() judge the table unchanged and keep
#    the stale stage file (farallon_bird-mammal, 2026-12-08: manifest 64,147 transects, stage 64,421).
# 2. not re-rendered: each ingest whose notebook changed in git after its target last ran
#    (targets::tar_meta() time), unless the change is only to the YAML header (the release reads it
#    itself) or the dataset is held (in_release: false); those are listed as (ok).
# run from the workflows directory, after `source ~/.config/calcofi/env.sh`
suppressMessages({library(DBI); library(duckdb); library(jsonlite)})
stage <- Sys.getenv("CALCOFI_STAGE_DIR", path.expand("~/_big/calcofi"))
stage <- file.path(stage, "parquet")
con <- dbConnect(duckdb()); on.exit(dbDisconnect(con, shutdown = TRUE))
n_bad <- 0
cat("1. staged row counts against data/parquet/*/manifest.json\n")
for (mf in Sys.glob("data/parquet/*/manifest.json")) {
  ds <- basename(dirname(mf)); f <- fromJSON(mf)$files
  if (is.null(f$table)) next
  for (i in seq_along(f$table)) {
    tb <- f$table[i]; d <- file.path(stage, ds, tb)
    pat <- if (dir.exists(d)) file.path(d, "**", "*.parquet") else paste0(d, ".parquet")
    got <- if (dir.exists(d) || file.exists(pat))
      dbGetQuery(con, sprintf("SELECT count(*) AS n FROM read_parquet('%s')", pat))$n else NA
    if (!identical(as.numeric(got), as.numeric(f$rows[i]))) {
      n_bad <- n_bad + 1
      cat(sprintf("  STALE %s/%s: manifest %s rows, stage %s\n", ds, tb,
                  format(f$rows[i], big.mark = ","), if (is.na(got)) "missing" else format(got, big.mark = ",")))
    }
  }
}
cat("2. ingests whose notebook changed after their last render\n")
m <- targets::tar_meta(fields = c(name, time, error), targets_only = TRUE)
for (qmd in Sys.glob("ingest_*.qmd")) {
  tgt <- paste0("ingest_", gsub("[-]", "_", sub("^ingest_(.*)[.]qmd$", "\\1", qmd)))
  t_run <- m$time[m$name == tgt]
  if (!length(t_run) || is.na(t_run)) next
  # a failed run updates the time too: it applied nothing
  err <- m$error[m$name == tgt]
  if (length(err) && !is.na(err)) {
    n_bad <- n_bad + 1
    cat(sprintf("  LAST RENDER FAILED %s (%s): %s\n", qmd, format(t_run, "%F %H:%M"), substr(err, 1, 120)))
    next
  }
  ct <- suppressWarnings(as.numeric(system(sprintf("git log -1 --format=%%ct -- %s", qmd), intern = TRUE)))
  if (!length(ct) || ct <= as.numeric(t_run)) next
  # what changed since the render: only the YAML front matter (read by the release itself) or the body
  rev0 <- system(sprintf("git rev-list -1 --before=%d HEAD", as.integer(t_run)), intern = TRUE)
  fm_end <- which(readLines(qmd, warn = FALSE) == "---")[2]
  hunks <- grep("^@@", system(sprintf("git diff -U0 %s HEAD -- %s", rev0, qmd), intern = TRUE), value = TRUE)
  starts <- as.integer(sub("^@@ -[0-9,]+ \\+([0-9]+).*", "\\1", hunks))
  yaml_only <- length(starts) && !is.na(fm_end) && all(starts <= fm_end)
  held <- any(grepl("^\\s*in_release:\\s*false", readLines(qmd, warn = FALSE)))
  kind <- if (held) "held (in_release: false), not in a public release" else
    if (yaml_only) "YAML header only, which the release reads itself" else NA
  last <- system(sprintf("git log -1 --format='%%h %%s' -- %s", qmd), intern = TRUE)
  if (is.na(kind)) {
    n_bad <- n_bad + 1
    cat(sprintf("  NOT RE-RENDERED %s: rendered %s, changed since (%s)\n", qmd, format(t_run, "%F %H:%M"), last))
  } else cat(sprintf("  (ok) %s: %s\n", qmd, kind))
}
cat(if (n_bad) sprintf("%d finding(s)\n", n_bad) else "all applied\n")
quit(status = if (n_bad) 1 else 0)
