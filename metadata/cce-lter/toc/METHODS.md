# Methods: cce-lter_toc

How the data in `cce-lter_toc` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

CalCOFI Total Organic Carbon (TOC) contains total organic carbon concentrations, combining both dissolved and particulate organic carbon, from water column bottle samples collected at multiple depths during California Cooperative Oceanic Fisheries Investigations (CalCOFI) cruises at CTD stations, run by the Scripps Institution of Oceanography (SIO) as part of the California Current Ecosystem Long-Term Ecological Research (CCE-LTER) program. The dataset covers the CalCOFI station grid off Southern and Central California and spans 2008 to 2017. TOC is measured onshore in the lab and reported as micromoles of carbon per liter of seawater. In open ocean waters, particulate organic carbon can be subtracted from TOC to estimate dissolved organic carbon, since particles there are typically small and evenly distributed. In coastal waters and at stations with high chlorophyll, particles are larger and unevenly distributed, so this subtraction does not reliably estimate dissolved organic carbon, and samples from the California Current Ecosystem are reported as TOC rather than converted. This dataset supports study of organic carbon cycling in coastal and open ocean waters of the California Current, for researchers studying carbon dynamics in the California Current ecosystem. It complements CalCOFI's Particulate Organic Carbon and Nitrogen (POC/PON) dataset, whose values are used together with TOC to estimate dissolved organic carbon in open-ocean samples.

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `abstract`._

## How it was collected

_To be written by the data provider._

## How it was processed

An acidified seawater sample (pH < 3) is sparged with CO2-free air to remove inorganic carbon, then injected onto a combustion column of platinum-coated alumina beads at 680 °C. Non-purgeable organic carbon is converted to CO2 and detected by a nondispersive infrared (NDIR) detector. Calibration: a 5-8 point curve of potassium hydrogen phthalate in Milli-Q water, 10-120 µM C. Protocol: http://cce.lternet.edu/data/methods-manual/augmented-cruises/dissolved-organic-carbon-and-total-nitrogen

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `methods_md`._

## Quality control and flags

QC flags present: No. Each value carries its coefficient of variation (SD / mean x 100), published as the value's standard deviation. 13 values near 2,100 µmol/L, the range of seawater inorganic carbon, are published pending the provider's answer (Q01). Exact duplicate rows are dropped and one undated row is held out (Q05).

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** ongoing

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Contact: laluwihare@ucsd.edu

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `contact`._

Creators: Lihini Aluwihare (Scripps Institution of Oceanography (SIO))

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: California Current Ecosystem LTER, CalCOFI - Scripps Institution of Oceanography, and L. Aluwihare. 2025. Total dissolved organic carbon measurements at standard depths in the water column from nine CalCOFI cruises, 2008-2017. ver 3. Environmental Data Initiative. https://doi.org/10.6073/pasta/ba2ce7e921448a75372109d9f2f5cab2.

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `citation_main`._

DOI: <https://doi.org/10.6073/pasta/ba2ce7e921448a75372109d9f2f5cab2>

_Source: `metadata/cce-lter/toc/dataset_meta.yml`, `doi`._
