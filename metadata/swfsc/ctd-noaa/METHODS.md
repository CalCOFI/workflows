# Methods: swfsc_ctd-noaa

How the data in `swfsc_ctd-noaa` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

CalCOFI Additional CTD Hydrographic Cast Data contains temperature, salinity, and dissolved oxygen measurements from CTD (conductivity-temperature-depth) casts taken during California Cooperative Oceanic Fisheries Investigations (CalCOFI) cruises and related NOAA cruises. The dataset covers primarily the CalCOFI station grid off Southern and Central California, with related NOAA cruises extending north into the Pacific Northwest and offshore, and spans 2002 to 2014. A CTD instrument is lowered through the water column at each station, recording temperature, salinity, dissolved oxygen concentration and saturation, and depth to about 1,000 meters. Most oxygen and salinity values here have not been calibrated against water samples, so users needing calibrated hydrographic data should use the SIO CalCOFI CTD cast and bottle datasets instead, which are corrected using bottle sample comparisons. This dataset is best used as a supplementary record of additional NOAA CTD casts outside the primary SIO hydrographic time series.

_Source: `metadata/swfsc/ctd-noaa/dataset_meta.yml`, `abstract`._

## How it was collected

_To be written by the data provider._

## How it was processed

CTD casts by NOAA SWFSC on CalCOFI and related NOAA cruises (ships New Horizon, Robert G. Sproul, David Starr Jordan, FRosti, Oscar Dyson, Miller Freeman, Bell M. Shimada, Ocean Starr). Values are reported at standard depths from 0 to 1,000 m. Per the provider, oxygen and salinity are mostly not calibrated against bottle samples.

_Source: `metadata/swfsc/ctd-noaa/dataset_meta.yml`, `methods_md`._

## Quality control and flags

QC flags present: No. Salinity and oxygen are mostly uncalibrated (ERDDAP summary). Some values look like sensor artefacts (surface salinity of 22-24 PSU offshore; oxygen of 12-13 ml/L at 6 degC on 2012-04) and are published pending the provider's answer (Q02).

_Source: `metadata/swfsc/ctd-noaa/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** ongoing

_Source: `metadata/swfsc/ctd-noaa/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Contact: ed.weber@noaa.gov

_Source: `metadata/swfsc/ctd-noaa/dataset_meta.yml`, `contact`._

Creators: Ed Weber (NOAA SWFSC)

_Source: `metadata/swfsc/ctd-noaa/dataset_meta.yml`, `creators`._

## References

_To be written by the data provider._
