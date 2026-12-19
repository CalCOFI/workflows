# Methods: swfsc_ichthyo

How the data in `swfsc_ichthyo` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

Ichthyoplankton (fish eggs and larvae) collected by bongo and manta net tows on CalCOFI cruises, processed by SWFSC. Counts are per net, with SWFSC's own effort (volume filtered, standard haul factor, proportion sorted). A tow with no egg, larva or invertebrate record is a true zero: it stays as a sample with its effort, and abundance rows are positive only. Counts of species codes that share a WoRMS AphiaID are summed per net; each code keeps its own name. A tow's and net's maximum depth is SWFSC's NetDepth, the estimated depth of the net when all wire is out (roughly the tow's maximum depth, from wire out and wire angle), not a measured depth: over a shallower sea floor the net did not reach it. Egg stages 12-15 are removed at source. Fish larger than larval size (mostly juveniles), counted in addition to the larvae, are in their own table, fish. Each net's side of a bongo pair and its tow number are in ichthyo_net. MOCNESS tows are not in the source.

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `description`._

**Before you use it:** A tow with no egg, larva or invertebrate record is a true zero: it stays as a sample with its effort, and abundance rows are positive only. Counts of species codes that share a WoRMS AphiaID are summed per net. A tow’s maximum depth is SWFSC’s NetDepth, an estimate of the net’s depth when all wire is out, not a measured depth. Egg stages 12–15 are removed at source. MOCNESS tows are not included.

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `notes_md`._

## How it was collected

**In one line:** Bongo and manta net tows on CalCOFI cruises

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `collection`._

## How it was processed

**Analysis:** Visual microscopy

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `analysis`._

**Analysed by:** CalCOFI, NOAA SWFSC

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `analysis_org`._

## Quality control and flags

QC flags present: No.

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** ongoing

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Creators: Noelle Bowlin (NOAA SWFSC)

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: Southwest Fisheries Science Center, 2026: CalCOFI Database. NOAA National Centers for Environmental Information, https://www.fisheries.noaa.gov/inport/item/20691.

_Source: `metadata/swfsc/ichthyo/dataset_meta.yml`, `citation_main`._
