#!/usr/bin/env Rscript
# Thin the published files (download zips, Darwin Core archives, EDI packages, CF netCDF) by the
# release archive's own policy (metadata/release_policy.yml, scripts/thin_releases.R): keep every
# object the current manifests list and every object a kept release's manifest lists (kept =
# consolidated, promoted, its predecessor — calcofi4db::thin_plan()); everything else is a
# candidate. Objects from before content-addressing (version-named archives, packages and netCDF
# release folders, the legacy publish/ichthyo/) are a SEPARATE list: kept for a kept release,
# a candidate otherwise. The per-release manifests and index pages are never touched.
#
#   Rscript scripts/thin_published.R              # dry run: what would go, with bytes (default)
#   Rscript scripts/thin_published.R --execute    # delete the candidates, append each publisher's
#                                                 # retired.json {path, since, doi, retired_utc}
#   Rscript scripts/thin_published.R --legacy-only / --content-only [--execute]
#
# A thinned object's history still leads to its data: retired.json names the Zenodo DOI of the
# release it was built from (versions.json), which holds exactly those rows.
suppressMessages({library(calcofi4db); library(glue); library(jsonlite); library(here); library(dplyr)})
args    <- commandArgs(trailingOnly = TRUE)
execute <- "--execute" %in% args
which   <- if ("--legacy-only" %in% args) "legacy" else if ("--content-only" %in% args) "content" else "both"
gcloud  <- calcofi4db:::find_gcloud()
https   <- function(b, p) glue("https://storage.googleapis.com/{b}/{p}")
get_json <- function(u) tryCatch(fromJSON(u, simplifyVector = FALSE), error = function(e) NULL)
policy  <- yaml::read_yaml(here("metadata/release_policy.yml"))

# the releases the archive keeps ---------------------------------------------------------
latest   <- trimws(readLines(https("calcofi-db", "ducklake/releases/latest.txt"), warn = FALSE)[1])
vjson    <- get_json(https("calcofi-db", "ducklake/releases/versions.json"))
versions <- vjson$versions %||% vjson
rel      <- thin_plan(versions, latest, policy$consolidated, policy$keep_latest %||% 2)
# a release thin_plan() keeps only because it is ALREADY retired has no data left to point at:
# it does not hold published objects either
rel$keep <- rel$keep & rel$reason != "already retired"
rel$doi  <- vapply(rel$version, function(v) {
  e <- Find(function(x) identical(x$version, v), versions); as.character(e$doi %||% NA) }, "")
cat(glue("releases: {sum(rel$keep)} kept ({paste(rel$version[rel$keep], collapse = ', ')}) of {nrow(rel)}"), "\n")

# every object under a prefix: path, bytes (read-only listing) ---------------------------
ls_objects <- function(bucket, prefix) {
  out <- system2(gcloud, c("storage", "ls", "-l", "-r", glue("gs://{bucket}/{prefix}")), stdout = TRUE, stderr = FALSE)
  out <- grep("^\\s*[0-9]+\\s+\\S+\\s+gs://", out, value = TRUE)
  p <- strsplit(trimws(out), "\\s+")
  pat <- paste0("^gs://", bucket, "/")
  tibble(bucket = rep(bucket, length(p)), bytes = as.numeric(vapply(p, `[`, "", 1)),
         path = sub(pat, "", vapply(p, `[`, "", 3)))
}
hex24 <- "/[0-9a-f]{24}/"
ver_re <- "v[0-9]{4}\\.[0-9]{2}\\.[0-9]{2}"
ver_of <- function(p) { v <- rep(NA_character_, length(p)); i <- grepl(ver_re, p); v[i] <- regmatches(p, regexpr(ver_re, p)); v }
url_path <- function(u, bucket) sub(glue("^https?://[^/]+/{bucket}/"), "", u)

# calcofi-db publish/: zip, dwca, edi ----------------------------------------------------
db <- ls_objects("calcofi-db", "publish/")
db <- db |> filter(!grepl("(index\\.html|manifest\\.json|manifest\\.csv|_manifest\\.json|portal_status\\.csv|retired\\.json)$", path))
db <- db |> mutate(
  publisher = sub("^publish/([^/]+)/.*$", "\\1", path),
  legacy    = !grepl(hex24, path),
  version   = ifelse(legacy, ver_of(path), NA_character_))

refs <- list()
add_ref <- function(v, p) refs[[length(refs) + 1]] <<- tibble(version = v, path = p)
# zip: the current manifest and each release's
zcur <- get_json(https("calcofi-db", "publish/zip/manifest.json"))
for (e in zcur$datasets %||% list()) for (b in e$bundles %||% list()) if (isTRUE(b$written)) add_ref("current", b$path)
zrel <- unique(sub("/manifest\\.json$", "", grep("^publish/zip/releases/.*/manifest\\.json$",
                    ls_objects("calcofi-db", "publish/zip/releases/")$path, value = TRUE)))
for (r in zrel) { m <- get_json(https("calcofi-db", glue("{r}/manifest.json")))
  for (e in m$datasets %||% list()) for (b in e$bundles %||% list()) if (isTRUE(b$written)) add_ref(basename(r), b$path) }
# dwca: each dataset's current manifest and each release's
for (k in unique(sub("^publish/dwca/([^/]+)/.*$", "\\1", db$path[db$publisher == "dwca"]))) {
  m <- get_json(https("calcofi-db", glue("publish/dwca/{k}/{k}_manifest.json")))
  if (!is.null(m$path)) add_ref("current", m$path) }
for (p in grep("^publish/dwca/releases/.*_manifest\\.json$", ls_objects("calcofi-db", "publish/dwca/releases/")$path, value = TRUE)) {
  m <- get_json(https("calcofi-db", p)); if (!is.null(m$path)) add_ref(basename(dirname(p)), m$path) }
# edi: a manifest names a package folder; every object in it is referenced
edi_refs <- function(v, csv_path) {
  m <- tryCatch(read.csv(https("calcofi-db", csv_path), colClasses = "character"), error = function(e) NULL)
  if (is.null(m) || !"path" %in% names(m)) return(invisible())
  for (f in m$path) for (p in db$path[startsWith(db$path, f)]) add_ref(v, p) }
edi_refs("current", "publish/edi/manifest.csv")
for (p in grep("^publish/edi/releases/.*/manifest\\.csv$", ls_objects("calcofi-db", "publish/edi/releases/")$path, value = TRUE))
  edi_refs(basename(dirname(p)), p)

# calcofi-files-public netcdf/ ------------------------------------------------------------
nc <- ls_objects("calcofi-files-public", "netcdf/") |> filter(grepl("\\.nc$", path)) |>
  mutate(publisher = "netcdf", legacy = !grepl(hex24, path),
         version = ifelse(legacy, ver_of(path), NA_character_))
for (ds in unique(sub("^netcdf/([^/]+)/.*$", "\\1", nc$path[grepl("^netcdf/[^/]+/", nc$path)]))) {
  h <- get_json(https("calcofi-files-public", glue("netcdf/{ds}/manifests.json")))
  rels <- h$releases %||% list()
  for (r in rels) add_ref(r$version, url_path(r$canonical_url, "calcofi-files-public"))
  if (length(rels)) { newest <- rels[[order(vapply(rels, `[[`, "", "version"), decreasing = TRUE)[1]]]
    add_ref("current", url_path(newest$canonical_url, "calcofi-files-public")) }
}

refs <- bind_rows(refs)
objs <- bind_rows(db, nc)
plan <- publish_thin_plan(objs |> select(path, bytes, legacy, version), refs, rel)
plan <- plan |> mutate(bucket = objs$bucket, publisher = objs$publisher)

gb <- function(x) sprintf("%.2f GB", sum(x) / 1e9)
show <- function(d, title) {
  cat(glue("\n== {title}: {nrow(d)} object(s), {gb(d$bytes)} =="), "\n")
  if (nrow(d)) print(d |> group_by(publisher, reason) |> summarise(objects = n(), GB = round(sum(bytes) / 1e9, 2), .groups = "drop"),
                     n = 50)
}
cand <- plan |> filter(!keep)
show(plan |> filter(keep), "kept")
show(cand |> filter(!legacy), "CANDIDATES — content-addressed objects no kept release lists")
show(cand |> filter(legacy), "CANDIDATES — pre-content-addressing leftovers (version-named, legacy)")
dir.create(here("data/publish"), showWarnings = FALSE, recursive = TRUE)
write.csv(plan, here("data/publish/thin_published_plan.csv"), row.names = FALSE, na = "")
cat(glue("\nplan written to data/publish/thin_published_plan.csv"), "\n")

if (!execute) { cat("dry run: nothing deleted (add --execute to delete the candidates)\n"); quit(status = 0) }

go <- cand |> filter(which == "both" | (which == "legacy" & legacy) | (which == "content" & !legacy))
stamp <- format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
for (pub in unique(go$publisher)) {
  g <- go |> filter(publisher == pub); bucket <- g$bucket[1]
  rj <- if (pub == "netcdf") "netcdf/retired.json" else glue("publish/{pub}/retired.json")
  old <- get_json(https(bucket, rj))$retired %||% list()
  new <- lapply(seq_len(nrow(g)), function(i) list(path = g$path[i], bytes = g$bytes[i], since = g$since[i],
                                                   doi = g$doi[i], reason = g$reason[i], retired_utc = stamp))
  f <- tempfile(fileext = ".json"); write_json(list(retired = c(old, new)), f, auto_unbox = TRUE, pretty = TRUE, null = "null", na = "null")
  for (chunk in split(g$path, ceiling(seq_along(g$path) / 200)))
    system2(gcloud, c("storage", "rm", paste0("gs://", bucket, "/", chunk)))
  system2(gcloud, c("storage", "cp", f, glue("gs://{bucket}/{rj}")))
  cat(glue("{pub}: deleted {nrow(g)} object(s), {gb(g$bytes)}; {rj} updated"), "\n")
}
