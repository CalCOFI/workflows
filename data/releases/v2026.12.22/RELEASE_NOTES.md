# CalCOFI integrated database release v2026.12.22

**Release date:** 2026-12-22 · **promoted** (`latest.txt`)

## The cetacean sightings join, as the Scripps Whale Acoustics Lab's final 2004-2025 survey, with its consent

`sio_cetacean-sightings` was withdrawn in v2026.10.08 because the copy first published was an
exploratory one the lab had not reviewed. It has been held since then and re-ingested from the
lab's own final product: the on-effort sightings and effort segments Michaela Alksne prepared,
public on GitHub since 2026-12-05 and archived on Zenodo (release `CalCOFI_v1.1`,
[10.5281/zenodo.25310974](https://doi.org/10.5281/zenodo.25310974), CC BY 4.0, seven authors).
The lab reviewed five private previews, and Simone Baumann-Pickering agreed to publication on
2026-12-17 (Q15). The lab then asked for an embargo, which kept the sightings out of v2026.12.19;
on 2026-12-20 it confirmed that the embargo covers only cruises after the 2025 paper (Q35). The
2004-2025 series is released here, and the ingest holds any cruise after 2025 until the lab sets
the embargo's length.

- **What enters.** 5,421 on-effort sightings on 3,431 effort segments, quarterly cruises 2004 to
  2025: 8,852 `sample` rows (a `transect` per segment, a `sighting` per sighting), 5,419 `obs`
  (`group_size`, the best estimate, per counted sighting), 47,043 `obs_attribute` rows (group-size
  range, calves, perpendicular and radial distance, angle off the bow, Beaufort, behaviour by the
  lab's codebook, and whether the segment was on transect) and `transect_length` for each
  on-transect segment in `sample_measurement`.
- **A sighting is placed at the animal.** 5,314 of the 5,421 sightings sit at the position worked
  out from the ship's position, the angle off the bow and the reticle or recorded distance; the
  other 107 stay at the ship's position (`position_method` says which).
- **`sample_track` is in a public release for the first time**: 8,745 paths, one per effort segment
  (start, middle and end in position and time, its length) and one sight line per placed sighting.
  Line-transect density needs the effort beside the sightings, and this table is the effort.
- **Farallon Institute's cetacean records are cut on the cruises this survey covers**, so a whale
  or dolphin group logged by both observer teams is not counted twice: 1,508 of Farallon's cetacean
  observations on 34 cruises are dropped (`obs` goes from 69,572 to 68,233 rows for
  `farallon_bird-mammal`, `obs_attribute` from 87,708 to 86,200). Its seals,
  sea lions and sea otters (which the SIO survey does not target), its seabirds, fish and turtles,
  its transects, and its cetaceans on the cruises before the lab's survey began or that it did not
  sail are unchanged (the rule is in the docs, "Two surveys of the same animals").
- **Still open.** 80 effort segments on two surveys (CC2023-03, CC2024-07) have no `cruise_key`,
  because the cruise reference cannot yet name those cruises (Q14).

**Consumers:** a new dataset key in `sample`, `obs_bio` and `obs_attribute`; a new table
`sample_track`; fewer `farallon_bird-mammal` cetacean rows after 2004. Cite the lab's Zenodo record
when you use the sightings.

## CTD corrections from the data team, and follow-ups to the download audit

- **Two CTD casts of the fall 2025 cruise return.** Casts 002 and 037 of 2511SR (both directions) were
  labelled with the wrong stations and were left out as too far from them. The data team corrected the
  labels on 2026-12-20: they are stations 90.0 27.7 and 80.0 60.0.
- **An impossible nitrate estimate is flagged.** On 2611SR cast 051 the station-corrected estimate ran
  from 53 to 397 µmol/L near the bottom (99-112 m down, 106-112 m up), where the bottles read 6 to 7.
  Nine of those one-metre values, 53 to 189, now carry quality code 8 (questionable). The other 12 were
  already left out as beyond the possible range.
- **38 bottle casts gain their cruise**: 34 of the David Phillip Dolphin (May 1973) and 4 of the Argo
  (January 1962), whose ships were missing from the ship list.
- **2022 eDNA carries its lab notes and accession numbers.** A new table, `edna_library`, gives the NCBI
  BioSample accession of each sequencing library. The provider's notes on each filter are in
  `obs_attribute`, and the two lab warnings (one possible contamination) are the `measurement_qual` of
  that filter's detections.
- **DIC values keep the same bottle from release to release.** Where two casts or two bottles fit a DIC
  sample equally well, the link was picked at random; it now goes to the lowest id. 34 of the DIC values
  move to another bottle this once, and 10 samples that had none are linked to one. No value changes.
- **11 bottle casts of April 1983 (cruise 8304) are credited to RV Wecoma** and gain their cruise. The
  file's ship code is Wecoma's and its ship name, Westwind, is not; Scripps' 1983 data report lists Wecoma.
- **53 pooled ZooDB samples lose a cruise that was guessed from the month.** ZooDB gives no ship for a
  sample pooled from several tows, so none of the 155 has a cruise now. ZooDB's own cruise label stays.

The bottle, eDNA and ZooDB items come from Betty Huang's audit of the downloads.

## CTD times on 45 cruises are now UTC, like every other dataset

On 45 cruises (August 1993 to July 2000, and November 2004 to January 2007) the original CTD files give the
ship's local time under a UTC heading. We now add 8 hours (7 on June 1998). Before, those casts sat 8 hours
before the bottle casts and net tows made at the same stations, and many carried the previous day's date;
now 5,172 of them match their bottle cast to the hour. Betty Huang found the error; the data team is asked to confirm it.
Two smaller disagreements are left as the files give them and asked about: five other cruises are about 1 or
25 hours early, and the first days of two of the 45 are a further day early (questions Q58 and Q60).

**Consumers:** `datetime` moves 8 hours later (7 on 1998-06) for 5,643 `calcofi_ctd-cast` casts in `sample`,
`obs_env` and `obs_ctd_full`; a new table `edna_library`; `measurement_qual` is no longer always NULL for
`calcofi_2022-edna`.

## Contents (generated)

| table | rows | |
|---|---:|---|
| `climatology` | 1,922,529 | partitioned |
| `cruise` | 872 |  |
| `dataset` | 22 |  |
| `dataset_taxon` | 2,124 |  |
| `edna_library` | 76 |  |
| `fish` | 10,856 |  |
| `grid` | 225 |  |
| `grid_crosswalk` | 673 |  |
| `ichthyo_net` | 76,777 |  |
| `isopycnal` | 713,747 |  |
| `lookup` | 26 |  |
| `measurement_type` | 354 |  |
| `obs` | 33,137,196 | deprecated → `obs_bio`, `obs_env` (objects removed in next) |
| `obs_attribute` | 620,319 |  |
| `obs_bio` | 3,223,270 |  |
| `obs_env` | 29,913,926 | partitioned |
| `region` | 4 |  |
| `sample` | 1,473,893 |  |
| `sample_measurement` | 1,817,934 |  |
| `sample_spatial` | 2,308,890 |  |
| `sample_track` | 16,226 |  |
| `ship` | 51 |  |
| `spatial` | 3,395 |  |
| `spatial_attribute` | 37,968 |  |
| `taxon` | 2,819 |  |
| `taxon_group` | 492 |  |
| `obs_bottle_full` | 11,135,892 | supplemental |
| `obs_ctd_full` | 288,130,390 | supplemental |
| `obs_mets_full` | 21,456,407 | supplemental |
| `sample_root` | 421,523 | supplemental |

**30 tables, 396,428,876 rows, 3.01 GB.**

**Datasets (22):** `calcofi_2022-edna`, `calcofi_bottle`, `calcofi_bottle-derived`, `calcofi_ctd-cast`, `calcofi_ctd-derived`, `calcofi_dic`, `calcofi_mets`, `calcofi_phyllosoma`, `calcofi_phytoplankton`, `cce-lter_euphausiids`, `cce-lter_iron`, `cce-lter_picoplankton-bacteria`, `cce-lter_zoodb`, `cce-lter_zooscan`, `cdfw_dungeness-crab`, `farallon_bird-mammal`, `sccoos_ifcb-ctd`, `sio_cetacean-sightings`, `sio_mesopelagic-fish`, `sio_pic-zooplankton`, `swfsc_cufes`, `swfsc_ichthyo`

**Validation:** 209 pass / 0 fail / 4 skip (consumer-contract suite, 2026-12-22T20:46:11Z).

**Software:** calcofi4db 4.48.2, calcofi4r 1.36.0.

## How to cite

> CalCOFI (2026). CalCOFI Integrated Database, release v2026.12.22 [Data set]. Scripps Institution of Oceanography, NOAA Fisheries, and California Department of Fish and Wildlife. https://calcofi.io/db-schema/?v=v2026.12.22

Cite the source datasets you use alongside the release:

- `calcofi_2022-edna` — Patin N, ODonnell G (2026). CalCOFI October 2022 Vertebrate eDNA. Version 1.0. Occurrence dataset. https://ipt-obis.gbif.us/resource?r=calcofi_october2022_edna&v=1.0 https://doi.org/10.15468/n52j6r
 · CC-BY-4.0
- `calcofi_bottle` — Scripps Institution of Oceanography, UC San Diego, 2026. CalCOFI Hydrographic CTD Bottle Data. https://calcofi.org/data/oceanographic-data/bottle-database/ · CC-BY-4.0
- `calcofi_bottle-derived` — CalCOFI. (2026). Oceanographic bottle dataset: derived products (from the CalCOFI Bottle Database 194903-202105). CalCOFI.io. https://calcofi.io/workflows/ingest_calcofi_bottle-derived.html · CC-BY-4.0
- `calcofi_ctd-cast` — Scripps Institution of Oceanography, UC San Diego, 2026. CalCOFI Hydrographic CTD Cast Profile Data. https://calcofi.org/data/oceanographic-data/ctd-cast-files/ · CC-BY-4.0
- `calcofi_ctd-derived` — CalCOFI. (2026). Oceanographic sensor dataset: derived products (from the oceanographic sensor dataset, 1m averaged bins). CalCOFI.io. https://calcofi.io/workflows/ingest_calcofi_ctd-derived.html · CC-BY-4.0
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
- `sccoos_ifcb-ctd` — CalCOFI – Scripps Institution of Oceanography · CC-BY-4.0
- `sio_cetacean-sightings` — Alksne, M. N., Thomas, L., Hildebrand, J. A., Jones, J. M., Thayre, B. J., Whitaker, K., & Baumann-Pickering, S. (2026). CalCOFI cetacean visual survey data, 2004-2025 (Version CalCOFI_v1.1) [Data set]. Zenodo. https://doi.org/10.5281/zenodo.25310974 · CC-BY-4.0
- `sio_mesopelagic-fish` — Koslow, J. Anthony (2016). CalCOFI Trawl Data. In California Cooperative Oceanic Fisheries Investigations (CalCOFI): Acoustic and Trawl Data. UC San Diego Library Digital Collections. https://doi.org/10.6075/J0BZ64DH
 · CC-BY-4.0
- `sio_pic-zooplankton` — *citation pending* · *license pending*
- `swfsc_cufes` — Southwest Fisheries Science Center, 2026: Continuous Underway Fish-Egg Sampler (CUFES) Database. NOAA National Centers for Environmental Information, https://www.fisheries.noaa.gov/inport/item/20692. · CC0-1.0
- `swfsc_ichthyo` — Southwest Fisheries Science Center, 2026: CalCOFI Database. NOAA National Centers for Environmental Information, https://www.fisheries.noaa.gov/inport/item/20691. · CC0-1.0

## Access

```r
con <- calcofi4r::cc_get_db(version = "v2026.12.22")
```
```python
con = calcofi4py.cc_get_db("v2026.12.22")
```
Parquet: `https://storage.googleapis.com/calcofi-db/ducklake/releases/v2026.12.22/parquet/{table}.parquet`; 
full history: [RELEASES.md](https://storage.googleapis.com/calcofi-db/ducklake/releases/RELEASES.md).
