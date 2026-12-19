# Methods: calcofi_bottle

How the data in `calcofi_bottle` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

Water samples from Niskin bottles on CalCOFI cruises since 1949: temperature, salinity, oxygen, nutrients, pigments, and C14. From 1993, when CTDs came into use, each bottle also carries the CTD's sensor values averaged over the 4 seconds surrounding the bottle's closure. The provider publishes it as two linked files: Cast, one row per hydrographic cast (the rosette the bottles came up on: date, position, weather, bottom depth), and Bottle, one row per bottle depth. That cast is not the oceanographic sensor dataset (calcofi_ctd-cast), although both come from the same station visit.

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `description`._

**Before you use it:** The provider publishes two linked files: casts (one row per hydrographic cast: date, position, weather and bottom depth) and bottles (one row per bottle depth). These casts are not the oceanographic sensor dataset (calcofi_ctd-cast), although both come from the same station visit. What is left out of the observations, and why: each bottle record carries a record indicator (RecInd), and only observations (RecInd 3, a bottle measured; 5, a value from the CTD at that depth; or no code) are rows in obs. Of the 895,354 bottle records in the 2023 file, 339,200 are not observations and have no row of their own in obs: 334,996 were interpolated to a standard depth (RecInd 7), 4,202 are extra bottles, usually at a duplicate depth (RecInd 6), and 2 are marked not to be used (RecInd 4). An extra bottle on the same cast within 1 m of an observed one is averaged into that bottle's value when the two agree (within the 90th percentile of such differences for that variable, and neither flagged); obs_attribute marks each averaged value. Every record, with its RecInd and its original value, is in the supplemental table obs_bottle_full. Where a provider's answer replaced a quality code, the original code is kept in obs_attribute (qual_before_override). 324 casts of 1949-1967 have a date but no time in the source; they read 00:00 here, as do 134 casts the source records at 00:00.

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `notes_md`._

## How it was collected

**In one line:** 10-liter Niskin bottles on a 24-place CTD-Rosette

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `collection`._

## How it was processed

**Analysis:** Laboratory analyses of water samples

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `analysis`._

**Analysed by:** CalCOFI

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `analysis_org`._

## Quality control and flags

QC flags present: Yes. Most parameters have associated precision and quality code columns. A RecInd column applies a record-level quality code to each bottle.

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** Quarterly; ongoing

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `maintenance`._

1949-1992: bottle samples only. From 1993, when CTDs came into use, the CTD's sensor values averaged over the 4 seconds around each bottle's closure are recorded with the bottle, for calibration. _Source: feedback on calcofi.io, CalCOFI/CalCOFI.github.io issue #69 (2026-12-17)._

## Who to ask

Contact: rswalethorp@ucsd.edu

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `contact`._

Creators: Rasmus Swalethorp (UCSD SIO)

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: Scripps Institution of Oceanography, UC San Diego, 2026. CalCOFI Hydrographic CTD Bottle Data. https://calcofi.org/data/oceanographic-data/bottle-database/

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `citation_main`._
