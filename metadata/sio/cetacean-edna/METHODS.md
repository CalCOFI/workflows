# Methods: sio_cetacean-edna

How the data in `sio_cetacean-edna` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

Cetacean species detections from environmental DNA (eDNA) in seawater samples collected by the NOAA CalCOFI Genomics Program (NCOG) at 10-40 m (a few deeper) on CalCOFI cruises, 2014-2016. Seven dolphin and whale species detected by metabarcoding: 1 = detected, 0 = not detected in a sequenced sample (a non-detection, not a confirmed absence). The 62 samples listed as "not sequenced, PCR negative" did not amplify, so they say nothing about any species: each stays a sample with no edna_presence rows (not a 0) until the provider says what a PCR negative means (Q04). Samples have no parent sample (each is a root event); the CalCOFI bottle each was filtered from is matched only as evidence of its time and cruise. Each sample is timed by its CTD-rosette bottle cast. Staged from the CalCOFI marine mammal Shiny app repository (CalCOFI/marmam-app).

_Source: `metadata/sio/cetacean-edna/dataset_meta.yml`, `description`._

## How it was collected

_To be written by the data provider._

## How it was processed

_To be written by the data provider._

## Quality control and flags

QC flags present: No. eDNA_Process (sequenced / not sequenced PCR negative) decides what is published: a sequenced sample gives edna_presence 1/0 for each of the seven species, with the process verbatim in obs.measurement_qual; a PCR-negative sample is a sample row with no obs (held until Q04 is answered).

_Source: `metadata/sio/cetacean-edna/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** archived

_Source: `metadata/sio/cetacean-edna/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Creators: Simone Baumann-Pickering (UCSD SIO); Julie Dinasquet (UCSD SIO)

_Source: `metadata/sio/cetacean-edna/dataset_meta.yml`, `creators`._

## References

_To be written by the data provider._
