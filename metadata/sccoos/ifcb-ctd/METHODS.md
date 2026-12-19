# Methods: sccoos_ifcb-ctd

How the data in `sccoos_ifcb-ctd` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

Imaging FlowCytobot (IFCB) phytoplankton summary for CalCOFI CTD water samples. Each IFCB sample (a "bin") is a measured volume of seawater from a CTD rosette bottle, typically at the surface and at the deep chlorophyll maximum, run through the instrument aboard CalCOFI cruises from August 2022 to July 2026. Every imaged cell is assigned to a class by an image classifier (autoclass), and the classes are matched to WoRMS. The summary reports, per bin, taxon and equivalent spherical diameter (ESD) size class (<10, 10-20, 20-40, >40 um), the number of cells imaged, the abundance (cells per ml analysed), and the mean and standard deviation of cell biovolume (um3) and ESD (um). Non-cell classes (bubbles, detritus, beads and similar) are removed upstream. The time series is short and has gaps (the instrument was not run on every cruise).

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `abstract`._

## How it was collected

_To be written by the data provider._

## How it was processed

Seawater from CTD rosette bottles is run through an Imaging FlowCytobot (IFCB). Volume analysed is 0.25 ml/min x (runTime - inhibitTime) / 60, from the instrument header. Each image is classified to its highest-scoring class by an image classifier (autoclass version 1), joined to its size features, converted from pixels to um (3.4 pixels per um), and grouped by taxon and ESD size class ([0,10), [10,20), [20,40), [40,inf) um). Abundance is images / volume analysed. Classes are matched to WoRMS (CalCOFI_IFCB_WoRMS_match.xlsx). Samples flagged `skip` in the provider's metadata are dropped.

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `methods_md`._

## Quality control and flags

Instrument data quality (filter volume, flow rate, focus and similar) is checked following the CalOOS IFCB SOP QC protocols. Bins flagged `skip` in the provider's metadata are removed. Images are classified automatically; class-level classifier accuracy is reported per taxon in the source (`Autoclass_Accuracy`, the provider's manual check of classifier v1: accurate cells / cells assigned, per class) but not published here, being a per-class figure rather than a per-image confidence (Q06).

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** Ongoing; updated after each CalCOFI cruise (CalOOS sheet: quarterly)

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Contact: vihou@ucsd.edu

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `contact`._

Creators: Andy Allen (J. Craig Venter Institute (JCVI) / Scripps Institution of Oceanography, UC San Diego); Vivian (Lin) Hou (Scripps Institution of Oceanography (SIO), UC San Diego)

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: CalCOFI – Scripps Institution of Oceanography

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `citation_main`._

DOI: <https://doi.org/10.6075/J05Q4WFB>

_Source: `metadata/sccoos/ifcb-ctd/dataset_meta.yml`, `doi`._
