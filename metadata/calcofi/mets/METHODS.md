# Methods: calcofi_mets

How the data in `calcofi_mets` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

CalCOFI Underway Surface Meteorological and Oceanographic Data (METS) contains continuously recorded surface ocean and weather measurements collected while the ship is underway between CalCOFI stations, as part of the California Cooperative Oceanic Fisheries Investigations (CalCOFI) program, conducted by the Scripps Institution of Oceanography (SIO). The dataset covers the CalCOFI station grid off Southern and Central California and spans 2004 to 2022. The ship's underway seawater system continuously measures temperature, salinity, dissolved oxygen, and chlorophyll fluorescence, while onboard weather instruments record wind speed and direction, air temperature, atmospheric pressure, and solar radiation. Temperature, salinity, and chlorophyll fluorescence are calibrated against CalCOFI's 0 to 7 meter bottle measurements using polynomial or linear regression, and the corrected values replace the raw sensor readings in the final data. Data quality varies by cruise, with chlorophyll and salinity data unavailable for some cruises. This dataset supports characterization of surface ocean conditions along the CalCOFI cruise track, for researchers studying environmental variability across CalCOFI surveys.

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `abstract`._

## How it was collected

**In one line:** The ship’s underway system, one reading a minute along the cruise track

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `collection`._

## How it was processed

**Analysis:** Ship’s thermosalinograph, weather and fluorometer readings

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `analysis`._

**Analysed by:** CalCOFI

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `analysis_org`._

## Quality control and flags

QC flags present: Yes. Underway temperature, salinity, and chlorophyll fluorescence calibrated against CalCOFI 0-7m bottle measurements using polynomial/linear regression fits. Derived variables (Pred_Temp, Pred_Sal, Pred_Chl) replace raw TSG measurements in final data.

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** Quarterly; ongoing

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Contact: rswalethorp@ucsd.edu

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `contact`._

Creators: Rasmus Swalethorp (UCSD SIO)

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: CalCOFI. Underway (METS) TSG/Meteorology Data. CalCOFI.org.

_Source: `metadata/calcofi/mets/dataset_meta.yml`, `citation_main`._
