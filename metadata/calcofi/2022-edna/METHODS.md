# Methods: calcofi_2022-edna

How the data in `calcofi_2022-edna` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

eDNA metabarcoding survey of vertebrates from water samples collected during the October 2022 CalCOFI cruise. Water filters from CalCOFI/GEMCAP stations off Southern California were run through one or two molecular assays: a mitochondrial D-loop assay (cetacean detections, incl. Delphinus and Megaptera novaeangliae) and a 12S rRNA "MiFish" assay (fish detections). Published as an intercalibration exercise (source datasetID "CalCOFI_Intercal") on GBIF/OBIS, linked to Patin et al. 2026 (Methods in Ecology and Evolution, https://doi.org/10.1111/2041-210x.70370). Sequence read counts are a semi-quantitative signal of PCR-amplified DNA, not abundance, and are not comparable between assays. Published as detections only: edna_presence = 1 and the read counts. The source archive holds positive detections only, so the absence of a row for a filter and taxon is not a non-detection for this dataset (a filter or assay run with no detection is simply missing, and absence cannot be inferred); this differs from sio_cetacean-edna, where 0 means not detected in a sequenced sample.

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `description`._

**Before you use it:** Water filters from CalCOFI/GEMCAP stations off Southern California were run through a mitochondrial D-loop assay (cetacean detections) and a 12S rRNA “MiFish” assay (fish detections). Sequence read counts are a rough signal of PCR-amplified DNA, not abundance, and are not comparable between the two assays. Only detections are published, so a missing row for a filter and taxon does not mean the taxon was absent. Published on GBIF/OBIS as an intercalibration exercise, linked to Patin et al. 2026 (Methods in Ecology and Evolution).

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `notes_md`._

## How it was collected

**In one line:** Seawater filtered at stations on the October 2022 cruise

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `collection`._

## How it was processed

**Analysis:** eDNA metabarcoding, D-loop and 12S MiFish assays

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `analysis`._

**Analysed by:** CalCOFI-UCSD SIO

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `analysis_org`._

## Quality control and flags

_To be written by the data provider._

## What this download leaves out

_To be written by the data provider._

## Changes over time

_To be written by the data provider._

## Who to ask

Contact: mailto:nvpatin@ucsd.edu

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `contact`._

Creators: Nastassia Patin (UCSD SIO); Garret O'Donnell (CalCOFI-UCSD SIO)

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: Patin N, ODonnell G (2026). CalCOFI October 2022 Vertebrate eDNA. Version 1.0. Occurrence dataset. https://ipt-obis.gbif.us/resource?r=calcofi_october2022_edna&v=1.0 https://doi.org/10.15468/n52j6r

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `citation_main`._

DOI: <https://doi.org/10.15468/n52j6r>

_Source: `metadata/calcofi/2022-edna/dataset_meta.yml`, `doi`._
