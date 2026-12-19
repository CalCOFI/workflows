# libs/cufes.R
# -----------------------------------------------------------------------------
# The two rules ingest_swfsc_cufes.qmd applies to each CUFES sample, kept here so
# tests/testthat/test-cufes.R can assert them:
#
# - cufes_position(): where a sample is. A CUFES sample is a segment (the pump
#   runs while the ship steams), so its position is the midpoint of the start
#   and stop positions, else whichever end has BOTH coordinates. A position is a
#   pair: the source end is chosen first, and a NaN/NA/Inf component disqualifies
#   that end, so a latitude is never paired with the other end's longitude.
# - cufes_egg_concentration(): Ed Weber's standardization (SWFSC, 2026-09-25,
#   questions swfsc_cufes Q01): eggs / m^3 = (count / (stop time - start time))
#   / ((start pump speed + stop pump speed) / 2), pump speed in m3/min (Q02).
#   Defined only where the minutes and both pump speeds are finite and positive;
#   otherwise NA, never a guess.

.cufes_ok <- function(x) !is.na(x) & !is.nan(x) & is.finite(x)

#' Position of a CUFES sample from its start and stop ends
#'
#' @param start_lat,start_lon,stop_lat,stop_lon numeric vectors (one per sample)
#' @return a data.frame with `latitude`, `longitude` and `position_source`
#'   (`midpoint`, `start`, `stop`, or NA when neither end has both coordinates)
cufes_position <- function(start_lat, start_lon, stop_lat, stop_lon) {
  ok        <- .cufes_ok
  use_mid   <- ok(start_lat) & ok(start_lon) & ok(stop_lat) & ok(stop_lon)
  use_start <- !use_mid & ok(start_lat) & ok(start_lon)
  use_stop  <- !use_mid & !use_start & ok(stop_lat) & ok(stop_lon)
  pick <- function(mid, a, b) ifelse(use_mid, mid, ifelse(use_start, a, ifelse(use_stop, b, NA_real_)))
  data.frame(
    latitude        = pick((start_lat + stop_lat) / 2, start_lat, stop_lat),
    longitude       = pick((start_lon + stop_lon) / 2, start_lon, stop_lon),
    position_source = ifelse(use_mid, "midpoint", ifelse(use_start, "start",
                        ifelse(use_stop, "stop", NA_character_))),
    stringsAsFactors = FALSE)
}

#' Minutes sampled, mean pump speed and whether a CUFES sample can be standardized
#'
#' @param start,stop POSIXct start and stop of the sample
#' @param pump_start,pump_stop pump speed at start and stop (m3/min)
#' @return a data.frame with `duration_min`, `pump_speed_mean` (m3/min),
#'   `volume_pumped_m3` and `conc_ok` (TRUE where minutes and both pump speeds
#'   are finite and positive)
cufes_effort <- function(start, stop, pump_start, pump_stop) {
  ok  <- .cufes_ok
  mins <- as.numeric(difftime(stop, start, units = "mins"))
  pump <- (pump_start + pump_stop) / 2
  data.frame(
    duration_min     = mins,
    pump_speed_mean  = pump,
    volume_pumped_m3 = mins * pump,
    conc_ok          = ok(mins) & mins > 0 & ok(pump_start) & pump_start > 0 &
                       ok(pump_stop) & pump_stop > 0)
}

#' Eggs per m3 pumped (Ed Weber's standardization, swfsc_cufes Q01)
#'
#' @param count egg count
#' @param duration_min,pump_speed_mean,conc_ok from [cufes_effort()]
#' @return eggs per m3, NA where `conc_ok` is not TRUE or the count is NA
cufes_egg_concentration <- function(count, duration_min, pump_speed_mean, conc_ok) {
  # not ifelse(): its result takes the length of the TEST, so a scalar conc_ok
  # would recycle the first sample's concentration onto every row
  out <- (count / duration_min) / pump_speed_mean
  out[!(rep_len(conc_ok, length(out)) %in% TRUE)] <- NA_real_
  out
}

#' The per-sample readings of a CUFES sample, as sample_measurement types
#'
#' One row per type the ingest emits into `sample_measurement` (download audit
#' 2026-12-16, finding 32): the start and stop temperature, salinity, wind, pump
#' speed and position of each sample, verbatim from Cufes.csv, plus the minutes
#' sampled and volume pumped that eggs per m3 is computed from. `source_column`
#' names the column of the wrangled `cufes` table each comes from.
#'
#' @return a data.frame with `measurement_type`, `source_column`, `description`,
#'   `units`, `valid_min`, `valid_max`
cufes_sample_measurement_types <- function() {
  per_end <- function(what, src, desc, units, vmin, vmax) {
    data.frame(
      measurement_type = paste0("cufes_", c("start", "stop"), "_", what),
      source_column    = paste0(c("start", "stop"), "_", what),
      description      = paste0(desc, " at the ", c("start", "stop"),
                                " of the CUFES sample (Cufes.csv ", c("Start", "Stop"), src, ")"),
      units = units, valid_min = vmin, valid_max = vmax, stringsAsFactors = FALSE)
  }
  rbind(
    per_end("temperature",    "Temperature",   "Sea surface temperature of the pumped water", "degC",    -2,   40),
    per_end("salinity",       "Salinity",      "Sea surface salinity of the pumped water",    "PSS-78",   0,   45),
    per_end("wind_speed",     "WindSpeed",     "Wind speed",                                   "knots",    0,   NA),
    per_end("wind_direction", "WindDirection", "Wind direction",                               "degrees",  0,  360),
    per_end("pump_speed",     "PumpSpeed",     "CUFES pump speed",                             "m3/min",   0,   NA),
    per_end("latitude",       "Latitude",      "Latitude (WGS84)",                             "decimal_degrees",  -90,  90),
    per_end("longitude",      "Longitude",     "Longitude (WGS84)",                            "decimal_degrees", -180, 180),
    data.frame(
      measurement_type = c("cufes_minutes_sampled", "cufes_volume_pumped"),
      source_column    = c("duration_min", "volume_pumped_m3"),
      description      = c(
        "Minutes the CUFES sample ran: Stop minus Start (Ed Weber, swfsc_cufes Q01)",
        "Water pumped through the CUFES sample: minutes sampled times the mean of the start and stop pump speeds (Ed Weber, swfsc_cufes Q01/Q02)"),
      units = c("min", "m3"), valid_min = c(0, 0), valid_max = c(NA, NA),
      stringsAsFactors = FALSE))
}

#' The per-sample readings of CUFES samples, long, one row per present value
#'
#' @param d the wrangled `cufes` table (one row per sample, with `cufes_uuid`
#'   and every `source_column` of [cufes_sample_measurement_types()])
#' @return a data.frame with `cufes_uuid`, `measurement_type`,
#'   `measurement_value`; an empty or non-finite cell is no row (never a zero)
cufes_sample_measurements <- function(d) {
  mt <- cufes_sample_measurement_types()
  missing <- setdiff(mt$source_column, names(d))
  if (length(missing))
    stop("cufes table lacks column(s): ", paste(missing, collapse = ", "), call. = FALSE)
  do.call(rbind, lapply(seq_len(nrow(mt)), function(i) {
    v    <- as.numeric(d[[mt$source_column[i]]])
    keep <- .cufes_ok(v)
    data.frame(
      cufes_uuid        = as.character(d$cufes_uuid[keep]),
      measurement_type  = rep(mt$measurement_type[i], sum(keep)),
      measurement_value = v[keep], stringsAsFactors = FALSE)
  }))
}
