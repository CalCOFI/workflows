# CalCOFI integrated database release v2026.12.09

**Release date:** 2026-12-09 · **promoted** (`latest.txt`)

## Bottle values: only observations feed anything derived, and every record is back with its record indicator

The bottle database mixes observations with records that are not observations, and its record
indicator (RecInd) is the only thing that tells them apart. The release carried RecInd as
`bottle.rec_ind` until v2026.06.26 and lost it at v2026.07.15, when `obs` replaced the raw-shaped
tables; from then through v2026.12.08 every record was published alike, unlabelled. The codes, from
the hydrographic database's own field description and the provider (Rasmus Swalethorp, 2026-12-04
and 2026-12-08): 3 is an observed bottle; 5 is a value from the CTD (or the STD before it) in place
of the bottle's, a measurement; 6 is an extra bottle, usually at a duplicate depth; 7 is a value
interpolated to a standard depth, mostly for nutrients; 4 is not to be used. A record with no code
is an observation; the current file has none. Of the 895,371 records, 474,987 are RecInd 3,
81,177 are 5, 4,202 are 6, 335,003 are 7 and two (2005) are 4.

- `obs`, and so `obs_env`, now carries only RecInd 3 and 5 for `calcofi_bottle`: 556,164 of the
  895,371 records. For temperature that is 549,381 of 884,383 values (38 % leave). Everything built
  from `obs` follows: the bottle `climatology` and anomalies, the bottle-derived sigma-theta,
  spiciness and nitracline, the Explorer, the transect apps and the station portal.
- A new supplemental table, `obs_bottle_full`, holds every bottle record in the shape of `obs` plus
  `rec_ind`, so a reader can choose the codes themselves: `cc_get_db(tables = "obs_bottle_full")`,
  then `WHERE rec_ind IN (3, 5)` or any other set.
- No cruise is left without observations. Ten cruises of 1969-1983 hold no RecInd 3 record at all;
  their RecInd 5 values are what keeps them in `obs`.

RecInd 6 is still out of `obs` in this release. On 2026-12-09 the provider asked that these extra
bottles be kept, averaged with the primary bottle they duplicate unless the two differ substantially.
All 4,202 were taken in 1995-2021; 4,045 sit within 1 m of a primary bottle on the same cast, and
where both carry a temperature the two are identical in two of three pairs and within 0.04 °C in nine
of ten. The rule waits on two definitions from the provider (how close is a duplicate, how different
is substantial); until it is applied, every RecInd 6 record is in `obs_bottle_full`.

**Consumers:** a `calcofi_bottle` series read from `obs` / `obs_env` has about 38 % fewer values, most
of them at the standard depths (0, 10, 20, 30, 50, 75, 100 m …) where the interpolated records sat.
A count, a mean or a climatology cell over bottle data changes; nothing changes for another dataset.
The values that left are in `obs_bottle_full`.

## Two days of underway data return: 13 January and 13 April 2013

The provider's underway (METS) files for cruises 2013-01-3322 and 2013-04-3322 write one whole day
as `01/2013/2013` and `04/2013/2013`, where 13 January and 13 April 2013 belong. Those dates did
not parse, and since METS entered the release (v2026.08.14) each day's records shared one key and
collapsed into a single record in `obs_mets_full`, with values taken arbitrarily from the day and
no date or time. The ingest now reads such a date as the day it replaces, and only on evidence: the
file has no well-formed row on that day and has rows on the day before and the day after. Both
files meet it (each block runs from 0:00 to 23:59 between the 12th and the 14th). 2,836 records
return on the January cruise and 2,250 on the April one (its file has 2,311 rows for the day, 61 of
them repeating a time already present), 35,602 values in all, and the two dateless records leave.
Asked of the provider as `mets_35`.

A row that still has no date or time is not released: without a time it cannot be placed on the
ship's track or in a series. Seventy such rows, with no position or value either, are dropped from
two 2018 spreadsheet files (2018-04-3322, 2018-06-33P4); the ingest stops if a cruise file holds
more than a stray positioned record without a time, since that is a timestamp that failed to parse.

## Contents (generated)

| table | rows | |
|---|---:|---|
| `climatology` | 1,922,529 | partitioned |
| `cruise` | 869 |  |
| `dataset` | 20 |  |
| `dataset_taxon` | 1,940 |  |
| `fish` | 10,796 |  |
| `grid` | 225 |  |
| `grid_crosswalk` | 673 |  |
| `ichthyo_net` | 77,888 |  |
| `isopycnal` | 709,787 |  |
| `lookup` | 26 |  |
| `measurement_type` | 305 |  |
| `obs` | 31,144,603 | deprecated → `obs_bio`, `obs_env` (objects removed in next) |
| `obs_attribute` | 455,195 |  |
| `obs_bio` | 1,586,706 |  |
| `obs_env` | 29,557,897 | partitioned |
| `region` | 4 |  |
| `sample` | 1,467,351 |  |
| `sample_measurement` | 843,553 |  |
| `sample_spatial` | 2,295,489 |  |
| `ship` | 48 |  |
| `spatial` | 3,395 |  |
| `spatial_attribute` | 37,968 |  |
| `taxon` | 2,606 |  |
| `taxon_group` | 438 |  |
| `obs_bottle_full` | 11,135,334 | supplemental |
| `obs_ctd_full` | 286,046,006 | supplemental |
| `obs_mets_full` | 19,962,111 | supplemental |
| `sample_root` | 419,410 | supplemental |

**28 tables, 387,683,172 rows, 2.95 GB.**

**Datasets (20):** `calcofi_2022-edna`, `calcofi_bottle`, `calcofi_bottle-derived`, `calcofi_ctd-cast`, `calcofi_ctd-derived`, `calcofi_dic`, `calcofi_mets`, `calcofi_phyllosoma`, `calcofi_phytoplankton`, `cce-lter_euphausiids`, `cce-lter_iron`, `cce-lter_picoplankton-bacteria`, `cce-lter_zoodb`, `cce-lter_zooscan`, `cdfw_dungeness-crab`, `farallon_bird-mammal`, `sio_mesopelagic-fish`, `sio_pic-zooplankton`, `swfsc_cufes`, `swfsc_ichthyo`

**Validation:** 203 pass / 0 fail / 4 skip (consumer-contract suite, 2026-12-10T00:41:54Z).

**Software:** calcofi4db 4.44.1, calcofi4r 1.34.0.

## How to cite

> CalCOFI (2026). CalCOFI Integrated Database, release v2026.12.09 [Data set]. Scripps Institution of Oceanography, NOAA Fisheries, and California Department of Fish and Wildlife. https://calcofi.io/db-schema/?v=v2026.12.09

Cite the source datasets you use alongside the release:

- `calcofi_2022-edna` — Patin N, ODonnell G (2026). CalCOFI October 2022 Vertebrate eDNA. Version 1.0. Occurrence dataset. https://ipt-obis.gbif.us/resource?r=calcofi_october2022_edna&v=1.0 https://doi.org/10.15468/n52j6r
 · CC-BY-4.0
- `calcofi_bottle` — Scripps Institution of Oceanography, UC San Diego, 2026. CalCOFI Hydrographic CTD Bottle Data. https://calcofi.org/data/oceanographic-data/bottle-database/ · CC-BY-4.0
- `calcofi_bottle-derived` — CalCOFI. (2026). CalCOFI Bottle Derived Hydrographic Products (from the CalCOFI Bottle Database 194903-202105). CalCOFI.io. https://calcofi.io/workflows/ingest_calcofi_bottle-derived.html · CC-BY-4.0
- `calcofi_ctd-cast` — Scripps Institution of Oceanography, UC San Diego, 2026. CalCOFI Hydrographic CTD Cast Profile Data. https://calcofi.org/data/oceanographic-data/ctd-cast-files/ · CC-BY-4.0
- `calcofi_ctd-derived` — CalCOFI. (2026). CalCOFI CTD Derived Hydrographic Products (from the CalCOFI CTD Cast Files). CalCOFI.io. https://calcofi.io/workflows/ingest_calcofi_ctd-derived.html · CC-BY-4.0
- `calcofi_dic` — Keeling, C.D.; Lueker, T.J.; Emanuele, G.; Dickson, A.G.; Martz, T.R.; Wolfe, W.H.; Mau, A. (2025). Discrete profile dissolved inorganic carbon, total alkalinity, water temperature and salinity measurements for CalCOFI (NCEI Accession 0301029). NOAA NCEI. https://doi.org/10.25921/3w9f-jd72 · CC-BY-4.0
- `calcofi_mets` — CalCOFI. Underway (METS) TSG/Meteorology Data. CalCOFI.org. · CC-BY-4.0
- `calcofi_phyllosoma` — CalCOFI - Scripps Institution of Oceanography and T. Koslow. 2017. Data pertaining to lobster phyllosoma, Panulirus interruptus, collection methods, locations, identification and staging (1951-2008, months of July and August) ver 4. Environmental Data Initiative. https://doi.org/10.6073/pasta/9e38121ebb26f1b59b7b39b2eff844fa · custom (https://portal.edirepository.org/nis/metadataviewer?packageid=knb-lter-cce.188.4)
- `calcofi_phytoplankton` — CalCOFI - Scripps Institution of Oceanography, California Current Ecosystem LTER, and E. Venrick. 2023. Temporal and spatial changes of the abundance and species composition of phytoplankton in the California Current from samples collected aboard CalCOFI cruises from summer 1996 through 2022. ver 4. Environmental Data Initiative. https://doi.org/10.6073/pasta/60edabfbfd85c623fce05822befaa071 · CC0-1.0 (https://creativecommons.org/publicdomain/zero/1.0/)
- `cce-lter_euphausiids` — Ohman, M.D. 2022. California Current Ecosystem Euphausiid data, Brinton and Townsend Euphausiid Database (BTEDB) ver 1. Environmental Data Initiative. https://doi.org/10.6073/pasta/4a92a0044bcd1523a4f994ece874a57d · custom (https://portal.edirepository.org/nis/metadataviewer?packageid=knb-lter-cce.313.1)
- `cce-lter_iron` — California Current Ecosystem LTER, CalCOFI - Scripps Institution of Oceanography, and K. Barbeau. 2017. Measurements of dissolved inorganic concentrations of nutrient iron and of iron limitation at selected stations and depths from CalCOFI cruises in the California Current System, Nov. 2002 - July 2004 (completed) ver 3. Environmental Data Initiative. https://doi.org/10.6073/pasta/63c4e57f87861db3acaf80d1dec103e1.
 · custom (https://portal.edirepository.org/nis/mapbrowse?packageid=knb-lter-cce.21.3)
- `cce-lter_picoplankton-bacteria` — Landry, M. (2004-2023). Picoplankton and Bacteria Abundance (CalCOFI Cruise). CCE LTER. · *license pending*
- `cce-lter_zoodb` — *citation pending* · custom (https://oceaninformatics.ucsd.edu/zoodb/)
- `cce-lter_zooscan` — *citation pending* · custom (https://oceaninformatics.ucsd.edu/zooscandb/)
- `cdfw_dungeness-crab` — Rogers-Bennett, L.; Jones, E.; Klemmedson, A. (2026). CDFW Dungeness Crab Megalopae from archived CalCOFI plankton samples (1949-2014). California Department of Fish and Wildlife, published through CalCOFI / Scripps Institution of Oceanography.
 · CC-BY-4.0
- `farallon_bird-mammal` — Sydeman, W. J., Veit, R. R., & Hyrenbach, K. D. (2025). CalCOFI Farallon Institute Seabirds [Dataset]. Farallon Institute. NOAA ERDDAP. https://oceanview.pfeg.noaa.gov/erddap/tabledap/CAC_FI_SBAS_tr.html · CC-BY-4.0 (https://oceanview.pfeg.noaa.gov/CalCOFI/app/resources/docs/Data_Sharing_Agreement_FarallonInstitute.pdf)
- `sio_mesopelagic-fish` — Koslow, J. Anthony (2016). CalCOFI Trawl Data. In California Cooperative Oceanic Fisheries Investigations (CalCOFI): Acoustic and Trawl Data. UC San Diego Library Digital Collections. https://doi.org/10.6075/J0BZ64DH
 · CC-BY-4.0
- `sio_pic-zooplankton` — *citation pending* · *license pending*
- `swfsc_cufes` — Southwest Fisheries Science Center, 2026: Continuous Underway Fish-Egg Sampler (CUFES) Database. NOAA National Centers for Environmental Information, https://www.fisheries.noaa.gov/inport/item/20692. · CC0-1.0
- `swfsc_ichthyo` — Southwest Fisheries Science Center, 2026: CalCOFI Database. NOAA National Centers for Environmental Information, https://www.fisheries.noaa.gov/inport/item/20691. · CC0-1.0

## Access

```r
con <- calcofi4r::cc_get_db(version = "v2026.12.09")
```
```python
con = calcofi4py.cc_get_db("v2026.12.09")
```
Parquet: `https://storage.googleapis.com/calcofi-db/ducklake/releases/v2026.12.09/parquet/{table}.parquet`; 
full history: [RELEASES.md](https://storage.googleapis.com/calcofi-db/ducklake/releases/RELEASES.md).
