# Methods: cce-lter_poc-pon

How the data in `cce-lter_poc-pon` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

CalCOFI Particulate Organic Carbon and Nitrogen (POC/PON) contains concentrations of particulate organic carbon and nitrogen from water column bottle samples collected at multiple depths during California Cooperative Oceanic Fisheries Investigations (CalCOFI) cruises since 2004, run by the Scripps Institution of Oceanography (SIO) as part of the California Current Ecosystem Long-Term Ecological Research (CCE-LTER) program. The dataset covers the CalCOFI station grid off Southern and Central California and spans 2004 to ongoing. Samples are filtered at CTD stations, frozen at negative 20 degrees Celsius, then acidified, dried, and analyzed onshore by high-temperature combustion at 1,000 degrees Celsius, which converts organic carbon to carbon dioxide and reduces nitrogen oxides to nitrogen gas, both measured by thermal conductivity. These measurements constrain the mean carbon-to-nitrogen ratio of small particulates and, compared against measured living biomass, estimate the biomass of suspended non-living detritus. This dataset supports study of organic carbon cycling and detrital biomass in the California Current, for researchers studying particulate organic matter dynamics. Its particulate organic carbon values are also used together with CalCOFI's Total Organic Carbon dataset to estimate dissolved organic carbon in open-ocean samples.

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `abstract`._

## How it was collected

_To be written by the data provider._

## How it was processed

1-L water samples from the CTD rosette's Niskin bottles are filtered onto precombusted glass-fiber filters, stored at -20 °C, dried for 48 h at 60 °C, acidified, and analyzed by high-temperature combustion (Perkin Elmer Model 2400 Elemental Analyzer) relative to standards and blanks. Carbon is measured as CO2 and nitrogen as N2 by thermal conductivity. Frequency: selected stations, seasonally. Protocol: http://cce.lternet.edu/data/methods-manual/augmented-cruises/particulate-organic-carbon-nitrogen

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `methods_md`._

## Quality control and flags

QC flags present: No. The source carries a free-text Notes column on 12 rows (e.g. "possible issue with order"), which is not published (Q05). Exact duplicate rows are dropped and samples with no depth or a conflicting depth are held out by the ingest (Q02, Q04).

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** Quarterly; ongoing

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Contact: rgoericke@ucsd.edu

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `contact`._

Creators: Ralf Goericke (Scripps Institution of Oceanography (SIO))

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: California Current Ecosystem LTER, CalCOFI - Scripps Institution of Oceanography, and R. Goericke. 2025. Particulate organic carbon and nitrogen measurements at selected depths in the water column from CalCOFI-CCE Augmented cruises in the California Current System, 2004 - November 2022 ver 10. Environmental Data Initiative. https://doi.org/10.6073/pasta/830ff22e75a9de5b493af48330e5fc4c.

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `citation_main`._

DOI: <https://doi.org/10.6073/pasta/830ff22e75a9de5b493af48330e5fc4c>

_Source: `metadata/cce-lter/poc-pon/dataset_meta.yml`, `doi`._
