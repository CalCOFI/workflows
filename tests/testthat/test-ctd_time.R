# CTD clock conversion (libs/ctd_time.R), used by ingest_calcofi_ctd-cast.qmd.
# Run from the repo root: testthat::test_file("tests/testthat/test-ctd_time.R")
root <- normalizePath(file.path(testthat::test_path(), "..", ".."))
source(file.path(root, "libs", "ctd_time.R"))
utc <- function(x) as.POSIXct(x, tz = "UTC")
fixture <- function() {
  con <- DBI::dbConnect(duckdb::duckdb())
  DBI::dbWriteTable(con, "ctd_cast", data.frame(
    cruise_key = c("1998-01-A", "1998-01-A", "1998-06-B", "2010-01-C"),
    datetime_start_utc = utc(c("1998-01-27 20:04:23", "1998-01-28 01:00:00",
                               "1998-06-02 03:00:00", "2010-01-05 12:00:00"))))
  con
}
offs <- data.frame(cruise_key = c("1998-01-A", "1998-06-B"), hours_added = c(8, 7),
                   first_cast_as_read = utc(c("1998-01-27 20:04:23", "1998-06-02 03:00:00")))
times <- function(con) DBI::dbGetQuery(con, "SELECT strftime(CAST(datetime_start_utc AS TIMESTAMP),
  '%Y-%m-%d %H:%M:%S') t FROM ctd_cast ORDER BY cruise_key, 1")$t

test_that("listed cruises move by their own offset, across midnight; others do not", {
  con <- fixture(); withr::defer(DBI::dbDisconnect(con, shutdown = TRUE))
  r <- convert_ctd_clock_to_utc(con, offs)
  expect_equal(times(con), c("1998-01-28 04:04:23", "1998-01-28 09:00:00", "1998-06-02 10:00:00",
                             "2010-01-05 12:00:00"))
  expect_equal(as.numeric(r$n_rows), c(2, 1)); expect_equal(r$first_utc[1], "1998-01-28 04:04:23")
})
test_that("a second call, a re-issued file or a missing cruise stops and changes nothing", {
  con <- fixture(); withr::defer(DBI::dbDisconnect(con, shutdown = TRUE))
  convert_ctd_clock_to_utc(con, offs); was <- times(con)
  expect_error(convert_ctd_clock_to_utc(con, offs), "no longer fit"); expect_equal(times(con), was)
  gone <- offs; gone$cruise_key[2] <- "1999-01-Z"
  con2 <- fixture(); withr::defer(DBI::dbDisconnect(con2, shutdown = TRUE)); was2 <- times(con2)
  expect_error(convert_ctd_clock_to_utc(con2, gone), "no longer fit"); expect_equal(times(con2), was2)
})
