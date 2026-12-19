# Methods: cce-lter_hplc-pigments-calcofi

How the data in `cce-lter_hplc-pigments-calcofi` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

High Performance Liquid Chromatography (HPLC) samples are collected from rosette bottles (from three to eight different depths in the photic zone) at stations located within the CCE region on CalCOFI cruises (since 2002, ongoing). The HPLC method is used to measure concentrations of chlorophylls and carotenoids in samples of particulate matter, which includes filtering and freezing the filter while at sea. The taxon-specific phyto-pigments are extracted back onshore. Concentrations of chlorophyll a are used as a proxy for phytoplankton biomass and concentrations of other taxon-specific pigments are used to determine contributions of phytoplankton taxa to total phytoplankton biomass.

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `abstract`._

## How it was collected

_To be written by the data provider._

## How it was processed

Samples are concentrated on GF/F filters by vacuum filtration and stored in liquid N2. Pigments are extracted in acetone and analyzed by reverse-phase HPLC for major chlorophylls and taxon-specific carotenoids (Goericke & Repeta 1993). 2002-2014 samples were analyzed by the Goericke Lab (SIO), 2014 on by the analytical facility at Horn Point Laboratory (UMCES). A 2023 inter-laboratory comparison found Chl a, divinyl Chl a, Chl b, Chl c, fucoxanthin, hexanoyloxyfucoxanthin and alloxanthin reasonably comparable; diadinoxanthin, peridinin, zeaxanthin and butanoyloxyfucoxanthin with sample-to-sample differences but no distinct bias; neoxanthin and prasinoxanthin typically higher at UMCES. Every sample carries a quality flag: 0 none, 1 TChl a <= 0, 2 accessory-pigment to TChl a ratio outside 2 SD of the MAREDAT relationship (Peloquin et al. 2013), 3 HPLC vs fluorometric TChl a outside 2 SD of their relationship (~5% of samples; not necessarily wrong). No data were removed for a flag. Protocol: https://ccelter.ucsd.edu/taxon-specific-photo-pigments-2023/

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `methods_md`._

## Quality control and flags

QC flags present: Yes, one per sample (0-3, see methods), published as measurement_qual (code set hplc-pigments-calcofi in measurement_qual.csv). Rows with a conflicting depth or with values crossed between QC flags, and one carotene value of 10,575 ug/L, are held out by the ingest (Q01, Q02, Q04).

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** ongoing

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Contact: rgoericke@ucsd.edu

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `contact`._

Creators: Ralf Goericke (Scripps Institution of Oceanography (SIO)); Mike Stukel (Florida State University (FSU)); Shonna Dovel (Scripps Institution of Oceanography (SIO))

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: California Current Ecosystem LTER, CalCOFI - Scripps Institution of Oceanography, R. Goericke, M. Stukel, and S. Dovel. 2023. High Performance Liquid Chromatography (HPLC) pigment analysis from rosette bottle samples at various depths from CalCOFI-CCE Augmented cruises in the California Current System, 2002 to 2023 (ongoing). ver 1. Environmental Data Initiative. https://doi.org/10.6073/pasta/99e2bad73df5fd4890237d31415820b8.

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `citation_main`._

DOI: <https://doi.org/10.6073/pasta/99e2bad73df5fd4890237d31415820b8>

_Source: `metadata/cce-lter/hplc-pigments-calcofi/dataset_meta.yml`, `doi`._
