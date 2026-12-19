# Methods: calcofi_bottle

How the data in `calcofi_bottle` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

Water samples from Niskin bottles on CalCOFI cruises since 1949: temperature, salinity, oxygen, nutrients, pigments, and C14. From 1993, when CTDs came into use, each bottle also carries the CTD's sensor values averaged over the 4 seconds surrounding the bottle's closure. The provider publishes it as two linked files: Cast, one row per hydrographic cast (the rosette the bottles came up on: date, position, weather, bottom depth), and Bottle, one row per bottle depth. That cast is not the oceanographic sensor dataset (calcofi_ctd-cast), although both come from the same station visit.

_Source: `metadata/calcofi/bottle/dataset_meta.yml`, `description`._

**Before you use it:** The provider publishes two linked files: casts (one row per hydrographic cast: date, position, weather and bottom depth) and bottles (one row per bottle depth). These casts are not the oceanographic sensor dataset (calcofi_ctd-cast), although both come from the same station visit.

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
