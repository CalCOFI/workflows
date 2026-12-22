# CalCOFI integrated database — release notes

What changed in each release of the CalCOFI integrated database, and why. One section per
release, newest first. A release is frozen once it is published, so a correction made later is a
new release with its own section here. Changes made since the newest release, when there are
any, come first under "Unreleased" and become the next release's section. Each release folder
also holds a `RELEASE_NOTES.md`: that release's section from this page plus a generated appendix
(tables, rows, datasets, validation gates, package versions).

<!-- maintainers: the `# Unreleased` heading below stays in this file even when it has no entries
(`promote_unreleased()` renames it at the next cut; the rendered page leaves it out while it is
empty). Conventions: `CLAUDE.md` § "Release rules" and the `release-run` skill. -->

# Unreleased

## The ZooScan download includes whether each tow was made by day or night

The provider's day or night call for each of the 1,483 ZooScan tows has been in the database since
v2026.12.19, but the download zips left it out because the dataset did not list the table that holds
it. The zips now carry it as `sample_measurement`. No value changes. Betty Huang found the gap.

# v2026.12.22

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

# v2026.12.19

## Six fall CTD cruises, IFCB phytoplankton, and the corrections from an audit of every download

The sections below are in the order a user is likely to notice them.

- **Fall cruises 2021-2026.** The CTD casts of the six fall cruises are re-processed by the CalCOFI
  data team, with bottle nutrients and an estimated nitrate.
- **A dataset joins.** IFCB phytoplankton imaging from the CalCOFI CTD casts (2022-2026) is new.
- **Fish eggs and larvae** are rebuilt from SWFSC's export of 2026-12-19.
- **Bottle data.** An extra bottle (record indicator 6) is averaged into the bottle it duplicates.
- **An audit of every download against its source** (61 findings) found values that were dropped,
  mislabelled or shifted in time. Each dataset's section says what changed, with counts. Sample
  times change in the underway (METS), iron, PIC, ZooDB and ZooScan datasets, and ZooDB carbon
  biomass, which was per cubic metre under a per square metre label, is now what its label says.
- **Names and downloads.** The bottle and CTD datasets are renamed, and every download zip is a
  Frictionless Data Package with the dataset's methods.

## The six fall CTD cruises 2021-2026 are re-processed, with bottle nutrients and estimated nitrate

Kelsey Vogel (SIO-CalCOFI) re-processed the November cruises 2111SR, 2211SR, 2311SR, 2411SR, 2511SR
and 2611SR and posted them on 2026-12-18, each as one `20-{cruise}_CTDPrelim.zip` holding the
downcast and upcast 1 m-binned files. They replace the archives this database read before. All six
are preliminary with bottle corrections (`sample.data_stage = 'preliminary_with_bottle'`), and all
now carry the provider's quality code on every corrected and averaged series. Counted in the
downcast files, which feed `obs`:

- **2511SR moves up a tier**, from sensor-only to bottle-corrected: its 47 casts gain
  bottle-corrected salinity (17,945 bins) and oxygen (17,948), the station-corrected nitrate
  estimate (16,342) and its first bottle values (492 bottle depths, 460 with nitrate).
- **Bottle nutrients arrive** for 2211SR (1,061 bottles with nitrate), 2411SR (430) and 2611SR
  (859), and grow for 2311SR (734 to 1,120). Nitrite, phosphate, silicate and ammonium come with
  them.
- **The station-corrected nitrate estimate arrives** for 2311SR (13,879 bins), 2411SR (17,784) and
  2611SR (17,119). 2211SR has none in the new files either.
- **More casts:** 2311SR goes from 71 to 75 casts and 2411SR from 47 to 48. 2111SR (75), 2211SR
  (73), 2511SR (47) and 2611SR (53) keep their counts, with re-processed values throughout.
- **2611SR is read once.** The in-cruise drop `20-2611_CTDCast.zip` that v2026.11.18 read is
  superseded by the packaged archive and is no longer read.

## A density average no longer includes a sensor the provider blanked

`sigma_theta_ave` (calcofi_ctd-derived) averaged in a sensor whose temperature or salinity the
provider had blanked and flagged bad, or that the ingest removed as the -99 missing marker, because
the file still wrote that sensor's own density unflagged (Betty Huang's audit, item 17: cast
0511_066d, 85 m, 26.223 is now sensor 1's 25.738). Such a sensor now counts as bad, as it already
did for temperature, salinity and oxygen. Measured against the staged data: 5,085 published
`sigma_theta_ave` values change on 124 casts in 20 cruises (4,890 on 2003-04-33RR, whose second
salinity sensor is -99 on every scan), the largest by 5.61 kg/m³, and 8 are removed where neither
sensor is usable. The mixed-layer depths computed from this density follow. In
`obs_ctd_full`, `sigma_theta_1` / `sigma_theta_2` now carry the provider's 8 or 9 from a blanked
sensor.

## IFCB phytoplankton from the CalCOFI CTD (2022-2026) joins the release, with the provider's consent

`sccoos_ifcb-ctd` has been staged but held since 2026-10-23 (`in_release: false`) while its provider
reviewed it in a private preview. Vivian (Lin) Hou, who prepared the summary for Andy Allen's
Imaging FlowCytobot (IFCB) program (JCVI / SIO), agreed to its publication in the preview's decision
form on 2026-12-08 (the dataset's consent question, Q17, which `check_dataset_consent()` reads). The
dataset is `in_release: true` from this release. The v2026.11.04 entry that says it was held out was
true when written and is not rewritten.

- **What enters.** 671 IFCB samples (Surface and deep-chlorophyll-maximum bottles) on 10 cruises,
  2022-08-14 to 2026-07-12, as 671 `sample` rows (one per IFCB bin, 19 to 132 per cruise); 37,468
  `obs` rows, `ifcb_abundance` (images per ml) and `ifcb_biovolume` (um3 per ml) for each taxon seen in
  each bin (18,734 of each; 103 taxa, 102 keyed to WoRMS, 39 of them also in other datasets'
  vocabularies); 29,658 `obs_attribute` rows that split each headline by the four
  equivalent-spherical-diameter classes (`ifcb_size_class`, `bin_label` the class, `count` the images);
  and 671 `sample_measurement` rows, `ifcb_volume_analyzed` (ml), the denominator of the abundance.
  Detections only: a taxon absent from a bin has no row, and no zero is written (Q09).
- **License is CC BY 4.0, the DOI's registered one; the provider has not yet confirmed it for the
  summary table.** The CalOOS dataset sheet says CC0 and the DOI 10.6075/J05Q4WFB's DataCite record
  says CC BY 4.0 (and cites Allen, 2025); the dataset is published under the stricter, registered CC BY
  4.0, which requires attribution, until the provider says otherwise. Q01 (do the DOI and that license
  cover the summary table?) and Q02 (authors, citation, funders) are asked and unanswered. The citation
  text ("CalCOFI - Scripps Institution of Oceanography") carries no year;
  `check_dataset_citation()` exempts that while Q02 is open and reports the citation differing from
  DataCite's as a warning.
- **Still open.** Q03: "unidentified cells" (four classifier classes with no taxon) are 197,900 of
  530,927 images (37%) and a dataset-local class in 668 of 671 bins (1,336 `obs` rows), kept as the
  provider has it. Q04: 120 cells of the kingdom Animalia (zooplankton and nauplii classes) in 101 bins
  (202 `obs` rows). Q10: the provider's Hemiaulus resolves to Eucampia in WoRMS and is summed into it in
  26 bins. Q11: `Count` is images, not cells, so a chain of diatoms counts once. Q15: two bins were
  analysed in under 2 ml (1.376 and 1.647 ml) and seven in under 3 ml; none is dropped. Q16: two bins
  with blank positions took them from the provider's metadata file, and one bin has no depth (Q05).
  The bins are not linked to their bottle samples (Q08).

**Consumers:** a new dataset key `sccoos_ifcb-ctd` in `sample`, `obs_bio` (realm `bio`) and
`obs_attribute`; four new measurement types (`ifcb_abundance`, `ifcb_biovolume`, `ifcb_size_class`,
`ifcb_volume_analyzed`); `taxon` and `dataset_taxon` rows for the 103 taxa, one of them
(`sccoos_ifcb-ctd:unidentified_cells`) a dataset-local key with no `worms_id`. Abundance counts
images, so for chain-forming diatoms it is not cells per ml (Q11). The license is CC BY 4.0: cite the provider's DOI
10.6075/J05Q4WFB (Q01 asks whether the DOI and license cover this summary table).

## Fish eggs and larvae from SWFSC's export of 2026-12-19: three recent cruises added, unsorted port nets gone

`swfsc_ichthyo` is read from the processed schema (`dbo`) of the export SWFSC's Ed Weber made on
2026-12-19, in place of the 2026-10-14 export. SWFSC now sends its processed and its unprocessed
(`stg`) tables separately; only processed nets are counted, and the cruise list is the union of
both, so every cruise other datasets were keyed to is still there.

- **Three cruises gain their fish eggs and larvae:** 115 starboard bongo nets on 2024-01 (RL, 36),
  2024-04 (SH, 58) and 2025-01 (RL, 21). `obs` gains 1,478 larva and 258 egg abundance rows
  (larvae counted 4,902,554 → 4,937,426, eggs 14,592,475 → 14,641,891). No count before 2024
  changes.
- **1,226 bongo port nets leave**: the port nets of 1977-12 to 1978-08 (David Starr Jordan and
  Velero IV) and 1983-02 (TC), no port net of which was ever sorted. SWFSC removed them. They had no
  counts, and they no longer stand in the denominator of a mean. Counting all bongo nets, the 1970s
  mean of anchovy larvae per net is now 317.7, as it is over starboard nets alone, against 175.0
  when the unsorted port nets were counted as zeros.
- **`sample`**: net 77,888 → 76,777, tow 74,385 → 74,495, site 59,976 → 57,124. The 2,967 sites
  that leave are stations without a sorted tow, which SWFSC now holds as unprocessed.
  `sample_measurement` loses the effort rows of the 1,226 nets and gains those of the 115.
- **Larval stage, five fishery species**: SWFSC no longer records a stage for northern anchovy,
  Pacific sardine, Pacific hake, jack mackerel and Pacific mackerel larvae (Ed Weber, 2026-11-06:
  those stage assignments were not reliable). Their lengths stay. The larva `stage` rows in
  `obs_attribute` go from 107,521 to 104,497, with the anchovy stage count going from 42,882 larvae
  to 116.
- **Inverts: tuna crab leaves.** SWFSC moved all 99 *Grimothea planipes* rows (644 crabs) out of
  the small-volume sample. With 128 new invertebrate rows on the new nets, the invert count is
  9,628 → 9,657 rows.
- **Cruise reference**: 739 → 744 cruises, none removed or re-keyed. Five new SWFSC cruise rows,
  2025-11 to 2026-11, take over cruises other datasets were already keyed to.
- **Not included**: SWFSC's unprocessed stations and tows, and Linsey Sala's 67 nets of 2024-08,
  for which SWFSC has no net rows yet.

**Consumers:** `swfsc_ichthyo` row counts change in `sample`, `obs_bio`, `obs_attribute`,
`sample_measurement`, `fish` and `ichthyo_net`. Means per net over the 1970s rise wherever unsorted
port nets were counted as zeros. 58 of the 72 SWFSC net ids the SIO Pelagic Invertebrate Collection
records for 2024-04 now resolve to a released `ichthyo_net` row.

## Bottle: extra bottles averaged into the bottle they duplicate; replicate carbon and pH, cast totals and the provider's codes restored

`calcofi_bottle` changes in five ways. The first follows Rasmus Swalethorp's answers of 2026-12-09
and 2026-12-10; the others answer Betty Huang's download audit of 2026-12-16.

- **Extra bottles (RecInd 6) are averaged into the bottle they duplicate.** This is our reading of
  his rule, and he may correct it (question Q20). An extra bottle is paired with the nearest kept
  bottle (RecInd 3, 5 or no code) on the same cast within 1 m of depth. For each variable the limit
  is the 90th percentile of the difference between the pair, over every pair where both have a
  value and neither is flagged 8 or 9. Where a pair is within the limit, `obs` holds the mean of
  the two under the kept bottle's key and depth. Beyond the limit, or where either value is flagged,
  the kept bottle stands alone. Of the 4,202 extra bottles, 4,045 pair within 1 m and 157 do not:
  89 are 1–3 m from a kept bottle and 68 are farther. Those 157 stay out of `obs`. In all, 20,293
  `obs` values are now a mean. The limits per variable are temperature 0.04 °C (3,660 pairs
  averaged, 385 beyond the limit), salinity 0.007 (3,587 / 386), oxygen 0.0433 ml/L (259 / 29),
  nitrate 0.1 µmol/L (215 / 18), phosphate 0.02 (219 / 18), silicate 0.2 (220 / 18) and
  chlorophyll-a 0.15 µg/L (156 / 15). The full table is
  `metadata/calcofi/bottle/recind6_limits.csv`. A variable with fewer than 10 pairs is not
  averaged: the four 14C series, alkalinity replicate 1 and pH replicate 1 have one pair each.
  Each averaged value has an `obs_attribute` row (`bin_label` `mean_with_duplicate_bottle`,
  holding the kept bottle's own value), and `obs_bottle_full` keeps every original value. The
  values changed are small: the largest is 0.027 °C in temperature, 0.0043 in salinity, 0.023
  ml/L in oxygen and 0.05 µmol/L in nitrate. In the bottle-derived products, 2,947 spiciness and
  TEOS-10 sigma-theta values change (by at most 0.0072) and 5 nitracline depths change (by at most
  0.32 m). Of the climatology cells for temperature, 492 change, by at most 0.0057 °C, and no cell
  is added or lost.
- **Replicate carbon and pH are back** (audit finding 23). The file reader guessed column types
  from the first 1,000 rows, and DIC2, TA2, pH1, pH2 and the DIC quality comment are blank until
  row 797,208, so every value in them was lost. calcofi4db 4.45.0 guesses types from the whole
  file. `obs` gains 224 `dic_rep2`, 234 `alkalinity_rep2`, 83 `ph_rep1` and 10 `ph_rep2` values.
  The DIC quality comment (55 bottles) now reaches `measurement_qual` of `dic_rep1` and `dic_rep2`,
  where the registry has always mapped it; 54 `dic_rep1` values gain one. Bounds are declared: 0–5,000 µmol/kg,
  and pH 6–9.
- **Four nitrates the ingest deleted are back, flagged** (finding 24). A ceiling of 60 µmol/L
  removed 66, 87, 95 and 95 µmol/L on cruise 1976-02-31AX, plus two RecInd 7 records. A bound is
  only a guard against sentinels, and the provider has already answered Q14 by distrusting every
  nitrate on that cruise. So the ceiling is gone, and the six values are back as the provider
  wrote them, flagged 8, so nothing derived uses them. Cast 24415 (17 bottles, placed on land)
  stays out, as the provider asked in Q15.
- **The provider's quality codes are kept beside our overrides** (finding 25). When the answers to
  Q13, Q14 and Q17 set code 8, they replaced 1,004 codes: 920 salinity and 84 nitrate. The code
  each one had before is now an `obs_attribute` row (`bin_label` `qual_before_override`, the code
  in `measurement_qual`). 1,001 of those codes were blank, including 917 salinity codes above 9
  that the ingest blanks by the provider's own rule (calcofi_bottle_01). The other three were 4, 5
  and 6.
- **Cast totals** (finding 26). The cast file's `IntChl` and `IntC14` enter `sample_measurement`
  as `chl_integrated_bottle` (13,414 casts) and `c14_integrated` (2,288 casts), in mg/m² per half
  light day as the provider gives them. They were read before but never kept.

**Consumers:** a bottle `obs` value can now be a mean, and `obs_attribute` says which ones are.
To get the source's own values, read `obs_bottle_full`. New `measurement_type` keys:
`chl_integrated_bottle` and `c14_integrated`. `obs_attribute` gains `calcofi_bottle` rows.

## The bottle and CTD datasets are renamed: oceanographic bottle and oceanographic sensor

Renamed on the 2026-12-17 call by Erin Satterthwaite and Rasmus Swalethorp (calcofi.io feedback
CalCOFI.github.io #68-#70). Only the display names change; every `dataset_key`, table and URL is
the same.

- `calcofi_bottle`: "CalCOFI Bottle Database" (short "Hydrographic Bottle") becomes **Oceanographic
  bottle dataset (bottle and associated 4 second averaged sensor data)** (short "Oceanographic
  Bottle"). Its description now says what it holds: bottles from 1949 and, from 1993, when CTDs came
  in, the CTD's sensor values averaged over the 4 seconds surrounding each bottle's closure.
- `calcofi_ctd-cast`: "CalCOFI CTD Cast Files" (short "CTD Cast Files") becomes **Oceanographic sensor
  dataset (1m averaged bins)** (short "Oceanographic Sensor").
- The two datasets computed from them follow: `calcofi_bottle-derived` is "Oceanographic bottle
  dataset: derived products" (short "Oceanographic Bottle Derived") and `calcofi_ctd-derived`
  "Oceanographic sensor dataset: derived products" (short "Oceanographic Sensor Derived"), with their
  descriptions and citations naming their source by its new name.

**Consumers:** `dataset.dataset_name` / `dataset_name_short` and `datasets.json` carry the new names,
so calcofi.io, the Explorer and the apps show them from this release; a script matching a dataset by
its old name should match `dataset_key` instead.

## Every download zip is a Frictionless Data Package, with the dataset's methods

Each dataset's download zips (CSV, Excel, Parquet) now carry `datapackage.json`, a Frictionless
Data Package (v2) describing every table: each column's type, its units and its meaning, the keys
that join the tables (only those that hold on the zip's own rows), and the licence and citation.
`frictionless::read_package()` in R and `frictionless.Package()` in Python open the CSV tables with
their types in one call; the README says how. No table changes. The zips' format version
(`CC_PUBLISH_FORMAT` zip, calcofi4db 4.46.0) moves to 2, so the next publisher run rebuilds and
uploads every dataset's zips once, under new content-addressed paths; `datasets.json` marks them
`conforms_to` the Data Package profile.

- **`METHODS.md` in every zip** (decision of the 2026-12-17 call): how the data were collected and
  processed, quality control and flags, what the download leaves out, changes over time, who to ask
  and references. Each of the 30 datasets with an ingest notebook has one at
  `metadata/{provider}/{dataset}/METHODS.md`, filled only from what its record already states (each
  paragraph names its source) and otherwise marked *To be written by the data provider*; providers
  edit it through a Google Doc (`scripts/sync_methods_drive.R`). `datapackage.json` lists `README.md`
  and `METHODS.md` as resources, and a dataset's `datasets.json` record links its methods
  (`links.methods`). The publisher stops if a dataset has none.
- **Column descriptions corrected** (`metadata/release_columns.csv`): `cruise.cruise_uuid` was
  described as a species identifier and `cruise.cruise_key` as the retired `YYMMKK`; both now say
  what they are, and the cruise, `measurement_type` and `sample` columns that showed only their own
  title (`Date Min`, `Units`) are described. They reach `metadata.json`, `columns.csv` and
  `datapackage.json` from the first release built with calcofi4db 4.46.0.
- **What `obs.csv` was missing** (Betty Huang's download audit of 2026-12-16; calcofi4db 4.47.0,
  in the same zip format 2):
  - *Standard counts* (finding 40). The zips read the catalog's `obs` view, which carries only
    the columns every observation shares, so `obs_bio`'s own columns never reached a zip. They
    now do, where the dataset fills them: `density_per_10m2`, `density_per_1000m3`,
    `std_haul_factor`, `prop_sorted`, `volume_sampled_m3`, `tow_type`. Fish eggs and larvae
    (`swfsc_ichthyo`) gain all six, ZooScan and krill (`cce-lter_euphausiids`) the per-10 m²
    count, ZooDB both counts, Dungeness crab `tow_type` and `prop_sorted`.
  - *Preliminary or final* (finding 18): `obs.csv` gains `data_stage` wherever its rows sit on a
    staged event, so a preliminary CTD value says so in the file you open first (CTD derived:
    262,583 of 2,026,530 rows preliminary).
  - *A name on every row* (findings 37 and 46): `obs.csv` gains `source_label`, the provider's own
    name for the row's taxon or class. A size or trophic class is not a taxon, so its rows keep an
    empty `scientific_name` and `common_name`, and the label sits in its own column: the 32,011
    bacteria and picoeukaryote rows and the 23,380 ZooScan egg, nauplius, multiple and other rows
    are now named.

## Fish eggs, CUFES and PIC net tows: what the ingest dropped is back, and PIC times are UTC

Betty Huang's audit of the download zips (2026-12-16) found readings the providers give that the
release left out, and one dataset whose local times were labelled UTC. Nothing already released
changes value, except the PIC times.

- **PIC zooplankton net tows (`sio_pic-zooplankton`): times are now UTC.** The collection records
  Pacific Standard Time, and until now that local time was published as UTC. Every tow time moves
  8 hours later (82,341 tows). Checked against the SWFSC tows of the same cruise and station:
  49,284 of 53,685 PIC tows started 8 hours "before" them, in summer and winter alike, so the
  clock is PST all year, never daylight time. Two tows whose start time is not a time of day
  (3148, 7015) had lost their date as well; they, and the 85 tows with no start time, now keep
  their date at local midnight (08:00 UTC). `sample.tow_type` now carries the net's SWFSC gear
  code where the PIC net type names one (73,843 tows), and three new `sample_measurement` types
  give each tow's `mesh_size` (81,255 tows), `wire_out` (14,990) and `tow_duration` (81,357).
  Tows that matched another tow on every released column fall from 26,404 to 11,851; the rest
  differ only by preservative, which is not released yet.
- **CUFES fish eggs (`swfsc_cufes`): each sample's readings.** 720,522 new `sample_measurement`
  rows, 16 types: start and stop sea-surface temperature, salinity, wind speed and direction, pump
  speed, latitude and longitude, plus the minutes sampled and the volume pumped that eggs per m³
  are computed from (`cufes_*`). The egg counts and eggs per m³ are unchanged.
- **Fish eggs and larvae (`swfsc_ichthyo`): the station's own readings.** SWFSC's bottom depth
  (`bottom_depth_station`, 27,409 of the 57,124 stations of the 2026-12-19 export) and bucket temperature (`bucket_temperature`, 26,253)
  are new `sample_measurement` types on the site sample. They sit beside, not instead of, the
  GEBCO `seafloor_depth_m` every sample carries; in v2026.12.09 the two agreed within 1 m at only
  1,000 of 29,267 stations (median difference 27 m). 228 bottom depths above 11,000 m, which read as line and
  station numbers, are left out and asked about (Q35). Where several species codes share one
  taxon (13 taxa), the new `obs_attribute` type `species_code` keeps each code's count on the
  32,830 observations of those taxa (32,855 rows).

**Consumers:** new `measurement_type`s in `sample_measurement` (`cufes_*`, `bottom_depth_station`,
`bucket_temperature`, `mesh_size`, `wire_out`, `tow_duration`) and `obs_attribute`
(`species_code`); a query that sums `obs_attribute.count` should filter on `measurement_type`.
PIC `sample.datetime` is 8 hours later than in v2026.12.09.

## Five net-tow datasets: what the downloads dropped or mislabelled is back (download audit, part 2)

Betty Huang compared every dataset download with the provider's own file (2026-12-16). For ZooDB,
Dungeness crab, krill, lobster larvae and mesopelagic fish:

- **ZooDB carbon biomass is per m², as labelled.** `zooplankton_biomass_carbon` (mg C/m²) held
  ZooDB's per-m³ figure at one decimal, a median 177 times too small; 6,507 values change (the
  largest by 5,004 mg C/m²) and 3,627 values that rounded to 0 where animals were counted are now
  positive. The per-m³ figure ships as its own type, `zooplankton_biomass_carbon_volumetric`
  (10,316 rows). ZooDB tow times were Pacific local time read as UTC: all 351 tows move 7 or 8 h
  later. The 155 pooled composites are `sample_type = 'region_pool'` (their `sample_key` changes
  from `…:tow:N` to `…:region_pool:N`) and carry their tow count (`tows_pooled`), region, cruise
  label and date.
- **Dungeness crab megalopae: one row per tow, the provider's count.** The 14 sorting-log tows the
  2015 time series re-examined no longer appear twice; the false 0 at 2009-04-16, 63.3/52 is gone,
  2006-04-19 at 21.6/39.7 reads 1, and the 1991-04-06 crab at 66.7/70 is added: *Metacarcinus
  magister* goes from 24 to 26 (`sample` 526 → 514, `obs` 1,456 → 1,446). `obs_attribute` gains the
  sorter's 455 notes on other larvae, 169 sample comments and the 5 CDFW specimen checks, verbatim.
- **Krill zeros are kept.** The provider screened every tow for the same species, so its 1,582,945
  zeros are recorded absences: `obs` for `cce-lter_euphausiids` goes from 100,505 to 1,683,450 rows.
  Each tow gains its end time (`sample_track`, 7,481 tows) and the provider's ship, region, cruise
  and station labels (`obs_attribute`); 24 more tows reach a `cruise_key` through their own cruise
  label (325 stay without one: their cruises are not in the SWFSC cruise list). Every tow now
  carries its maximum depth (`depth_max_m`, the provider's MaxDepth, 0–1,200 m on 7,482 tows; it was
  blank). It reads like a target from the wire paid out, not a measured depth: on 46 tows at shelf
  and island stations it lies 11–180 m below the charted seafloor (median 45 m). Those tows are kept
  as given, the release counts them apart from measured depths with a ratchet of their own (46),
  and they are listed by cruise for review in workflows#332 (krill Q19).
- **Lobster larvae (phyllosoma) keep the provider's counts and effort.** Tow 679's stages 1 and 2
  read 6.55 and 1.09 again (they were rounded to 7 and 1): a count the provider scaled to a
  fraction is a `stage_count_scaled` row, the value in `bin_value` and the stage in `bin_label`;
  `obs_attribute.count` stays a whole number for every dataset. Each tow carries the volume of water it filtered (`volume_sampled`, m³, 1,859
  tows; the source labels it ml/1000 m³, Q05), its aliquot (`aliquot_pct`) and, on 84 tows, the
  factor the counts were scaled by (`aliquot_adjustment`), plus its sorting lab, study flag and ship
  code. The counts are already scaled to the whole sample, so per-1000 m³ densities need no further
  sorting correction.
- **Mesopelagic fish carry their effort.** All 102 tows gain `volume_sampled` (15,777–59,846 m³), the
  provider's fish per m³ and per m² (`fish_density_total`, `fish_abundance_areal_total`, 0 on the 24
  tows that caught none) and the net's target depth (`net_target_depth`, 150 or 500 m).
- **`abundance` no longer says to multiply by a haul factor** for every dataset: only the SWFSC fish
  egg and larva tows carry one.

**Consumers:** 19 new measurement types; ZooDB region-pool
`sample_key`s change; phyllosoma and mesopelagic counts gain per-1000 m³ densities in `obs_bio`.

## Underway (METS) data: 23 cruises move back 8 hours to where the ship was, two cruises return, and the calibrated series reach `obs`

Betty Huang's download audit (2026-12-16) found the underway times on the 2016-2022 cruises
shifted by our ingest, two workbooks never read, and the provider's calibrated series left out.
No measured value changes: of 937,959 records matched before and after (cruise, type and time), none differs.

- **Times are UTC, as recorded.** The ingest added 8 hours to the 22 workbook cruises (2016-01 to
  2022-11) and to 2009-03 (0903JD, whose columns say PST), so each record sat 8 hours from where
  the ship was: a median 74 to 96 km from the same cruise's own net tows, bottle casts and CTD
  casts. Read as UTC, the ship is a median 0.0 to 1.9 km from them, as on every other cruise. The
  ingest now checks every cruise against its tows (40 cruises; the worst median is 1.7 km) and stops
  if one drifts.
- **2018-04 and 2018-06 return**: their workbooks open on a Notes sheet and were never read.
  4,006 more `sample` rows and 1.49 million more `obs_mets_full` records.
- **The calibrated series are in `obs`.** `pred_temp_c`, `pred_sal_psu` and `pred_chl` (TSG
  temperature and salinity and fluorescence calibrated against CalCOFI's near-surface bottles, per
  the provider's processing notes) were only in `obs_mets_full`; `obs` now carries 39,323, 40,175
  and 40,639 of them on 23 to 29 cruises. `obs` goes from 511,943 to 684,416 rows.
- **Fluorometer volts are no longer called chlorophyll.** In the 2016-2022 workbooks `ChlFluor` is
  raw sensor output in volts, per the provider's notes: it is now `chl_fluor_v` (V; 472,113 records,
  31,064 in `obs`). `chl_fluor` (µg/L) keeps the 2010-2015 files (16 cruises). For chlorophyll in
  µg/L on the later cruises use `pred_chl`.
- **Units the provider's notes give** are now stated: `par_surf` µE/m²/s, `oxygen` mL/L, and °C,
  PSU and µg/L for the calibrated series.
- **Two sentinels removed**: 24 `pred_temp_c` of 65,535 (2022-04) and one `pred_chl` of -34.8
  (2015-04), outside the bounds now declared for those series.
- **The description is corrected**: the calibrated values sit beside the raw readings, which are
  kept; they never replaced them.

**Consumers:** `datetime` moves 8 hours earlier on 23 cruises (positions and values do not change); new
`measurement_type` `chl_fluor_v`; `chl_fluor` ends at 2015; `pred_temp_c`, `pred_sal_psu`,
`pred_chl` appear in `obs`. Questions mets_02, 05, 06, 07, 08 and 19 carry the evidence for the
provider to confirm.

## Farallon birds and mammals: every animal is named, at the rank the observer could name it, and behaviour labels match their codes

Betty Huang's download audit (2026-12-16) found four Farallon naming errors of ours. No count,
transect or position changes; only the names and labels attached to them do.

- **An unidentified group is named for the group, never for one member.** The 21 "Unidentified …"
  bird codes all keyed the class Aves, which the release then called "Unidentified Albatross"
  (41,423 animals); the 9 mammal codes keyed Mammalia, called "Unidentified Balaenoptera". Each
  code now keys the lowest rank its name covers: Unidentified Shearwater, Petrel and Procellarid
  the family Procellariidae, Unidentified Gull and Tern the family Laridae, Unidentified Murrelet
  and Auklet the family Alcidae, Unidentified Dolphin the family Delphinidae, Unidentified Whale
  and Cetacean the infraorder Cetacea, and so on (37 codes onto 26 taxa). Aves keeps 184 animals
  (Unidentified Bird and raptor) and is called "birds"; Mammalia keeps 211 and is called
  "mammals". Rows naming one taxon twice on a transect fall from 592 pairs to 80.
- **Common Dolphin (CODO) is the genus *Delphinus*,** as the provider's code list ("Delphinus sp.")
  says, not the species *D. delphis*: 929 observations, 65,180 animals move from `worms:137094` to
  `worms:137015`. Short-beaked Common Dolphin (SBCD) stays the species.
- **Every species code the observations use is named.** 48 codes (land and shore birds, sharks,
  turtles, *Velella*, unidentified fish) had no taxon, so 759 observations of 2,251 animals had a
  NULL `taxon_key`. All are named now except CRAB, which records a crab pot (4 observations).
- **Behaviour labels are read from the code, not the row number of the code list.** Code 3 is
  Feeding (2,524 observations, 64,172 animals, unlabelled until now) and code 4 Following (4,102,
  which read Feeding); codes 5, 6 and 7 are not in the provider's list and read "not defined by
  provider (code N)" until the Farallon Institute says (Q15). `obs_attribute.bin_value` now carries
  the code.
- **Left out by the provider's rule, and now said so:** transect bins shorter than 1 km (274 bins,
  607 animals), which the Farallon Institute leaves out of its analyses, as the dataset
  description now states.

**Consumers:** `taxon_key` changes for 37 unidentified codes and CODO; 48 codes gain a taxon;
`obs_attribute.bin_label` and `bin_value` change for `behavior`.

## DIC, dissolved iron, picoplankton and 2022 eDNA: fixes from the download audit

Betty Huang's audit of the download (2026-12-16) found places where these four datasets showed
something other than what their providers gave. No measured value changes.

- **Dissolved iron times are no longer shifted by 8 hours.** The source column is labelled PST
  but holds UTC: read as UTC, all 52 iron samples taken at a bottle-cast station fall on the cast's
  own time. Through v2026.12.09 we added 8 hours. All 170 `cce-lter_iron` samples and
  observations now show the provider's time, 8 hours earlier than before (question Q02).
- **7,216 picoplankton and bacteria samples on 34 cruises now carry a `cruise_key`.** Their cruise
  ids use five ship codes the cruise reference does not use (325S, 33SR, 33RL, 31OS, 32BH for
  Shimada, Sally Ride, Reuben Lasker, Ocean Starr and BH). These are now translated through
  `metadata/ship_renames.csv`, and the provider's own `Cruise` month names the cruise. All 16,017
  samples are now keyed (27,782 more observations), and no key that was set before changes.
- **DIC samples are linked to their bottle cast by cruise and station.** 3,895 of the 4,391 DIC
  rows are dated the 1st or the 20th of the month, which stands in for the cruise, so the
  date match found a cast for only 1,086. A row with no date match is now matched to the bottle
  cast of its cruise at its station: 3,169 more rows find a cast and 3,149 a Niskin. The CTD
  temperature in the DIC file agrees with that Niskin's temperature within 0.05 °C on 99.3% of
  them. Their values now sit on the shared bottle sample, so 3,130 DIC-only `sample` rows
  go (3,263 → 133), and 15,841 of the 16,391 DIC observations share a bottle sample (up from
  3,659). The date shown stays the provider's.
- **DIC times are the provider's `Time_UTC`** where it gives one: 574 observations on 144
  source rows from 1984 to 2001, which were all shown at 00:00 before. A `0:00:00` in the source
  means no time was recorded, and such a row still shows 00:00.
- **DIC keeps the samples the source gives no depth.** 3 samples' 6 alkalinity and DIC values are
  published with an empty depth; 2 of them were left out before.
- **DIC quality flags have meanings.** `metadata/measurement_qual.csv` now carries the WOCE
  bottle codes for DIC (2 acceptable, 3 questionable, 4 bad, 9 not sampled), which the NCEI
  record names (question Q05, proposed).
- **2022 eDNA filters carry their station and more of their water.** All 47 filters now have the
  `site_key` the provider names (`locationID`, e.g. `082.7 046.1`). Each also gets 4 new
  `sample_measurement` rows (188 in all): `temperature`, `salinity`, and the new types
  `edna_volume_collected` and `edna_volume_extracted` (ml).
- **Left out, on purpose.** The 22 "Chla response to Fe+" values in the iron source stay out
  until the provider says what the number is (iron Q01). The dataset's description now says so.

**Consumers:** `cce-lter_iron` times move 8 h earlier. DIC values move from `calcofi_dic:bottle:…`
keys onto `calcofi_bottle:bottle:…` keys, so a query by DIC `sample_key` finds fewer rows; query by
`dataset_key`. There are two new measurement types.

## ZooScan: each tow's time and day or night, and the 2025-2026 cruises

Things the ZooScan zooplankton (`cce-lter_zooscan`) download lacked, found in Betty Huang's audit
of the download against the provider's file (2026-12-16). No abundance, biomass or size value
changes.

- **Tow times.** Through v2026.12.09 all 1,483 tows were published at 00:00 on their date: the
  provider's `local_time_pst` was read as a clock type that the time parser then failed on. Each
  tow now carries its time, converted to UTC (+8 h, because the provider's time is Pacific Standard
  Time all year: the nearest CTD cast at the same station precedes the tow by a median 7.27 h in
  winter and 7.20 h in summer, where a daylight-saving clock would differ by an hour). 499 tows
  move to the next UTC day; none changes year. Every `obs` row of the dataset (126,692) carries the
  new time.
- **Day or night.** The provider's call for each tow is a new per-sample measurement, `day_night`
  in `sample_measurement` (1 = day, 0 = night): 796 day and 687 night tows.
- **46 tows gain a `cruise_key`.** The tows of the provider's cruises 202511SR, 202601RL and
  202604SH had none, because the ingest accepted only cruises in SWFSC's cruise list, which ends
  in 2025-07. They now take the provider's own designation: `2025-11-33P4` (20 tows),
  `2026-01-33UD` (20) and `2026-04-3322` (6), cruises the release already lists. The newer 2026
  tows on the ZooScan portal are not in this release (the source file is the 2026-06-26 scrape).

**Consumers:** `sample.datetime` and `obs_bio.datetime` change for every ZooScan row (time of day;
499 dates); a new `measurement_type` `day_night`; `cruise_key` filled on 46 tows (1,058 `obs`
rows of abundance and biomass, 977 of size and individual carbon).

# v2026.12.09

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

# v2026.12.08

## Farallon transect bins shorter than 1 km are dropped

Farallon Institute bird and mammal transect bins under 1 km, and their observations, are no longer
released: the Farallon Institute leaves them out of its own analyses, and a tiny bin can turn a few
birds into an extreme density per km². 274 of 64,421 transects (0.4 %) and 105 of 87,813
observations go; bins with no recorded length stay.

## Farallon transects now carry the length and area they surveyed

Each Farallon bird and mammal transect now has its surveyed `transect_length` (km) and its new
`transect_area` (km², the strip surveyed, as the Farallon Institute supplies it) in
`sample_measurement`, so a count can be turned into a density per km² surveyed from the release
alone, without a separate file of areas. `transect_length` was the cetacean survey's segment length;
it is now one type for both datasets. Join `sample_measurement` (filtered on
`dataset_key = 'farallon_bird-mammal'` and `measurement_type`) to `obs` on `sample_key`. A bin with
no recorded length or area has no row for it.

## Phytoplankton abundance is in cells per 100 ml

The unit of `phytoplankton_abundance` (CalCOFI Phytoplankton, Venrick) was labelled cells/L, marked
provisional. It is cells/100 ml, confirmed, and question Q02 is closed. Only the label changes; no
value changes.


## Two calcofi.org links point at archived copies

calcofi.org was rebuilt in December 2026. The bottle database's download zip and the DIC page now
answer 404, so `calcofi_bottle`'s `link_data_source` and `calcofi_dic`'s `link_calcofi_org` point at
their Internet Archive copies (2025-10-24 and 2026-11-26). The site's other data pages answer
"Permission Denied" for now; they are reported, not blocking, and stay as they are.

## The BOEM Pacific oil and gas leases layer is the gazetteer's v1.1.10

`ingest_spatial` was re-rendered to apply its pending notebook change, and it picked up the gazetteer's
newer pin of `boem_pacific_og_leases` (v1.1.5 to v1.1.10, still 30 features); every other layer is
unchanged.

# v2026.11.26

## A row's id now changes only when its own dataset changes

`obs_id`, `obs_attribute_id`, `sample_measurement_id` and `root_id` were each one running number
over a whole table, across every dataset. So when one dataset gained rows, every dataset sorted
after it was renumbered. The 17 CTD casts added to cruise 2611 in v2026.11.25 gave all 487,616
ichthyoplankton observations an `obs_id` 2,354 higher although no other column of those rows
changed, and the same happened to fifteen datasets. Because a published file is named for the
content of its rows, ids included, every dataset's `obs` file was written again at each release,
and the download zips would all have been rebuilt.

Each dataset now owns a block of numbers, listed in `metadata/id_block.csv` and never changed or
reused:

- `obs_id`, `obs_attribute_id` and `sample_measurement_id` are `id_block × 10,000,000,000 + n`,
  where `n` counts that dataset's own rows from 1 (still `BIGINT`, every value below 2^53);
- `root_id` is `id_block × 5,000,000 + n` over that dataset's own root samples (still `INTEGER`).

Within a dataset the rows are numbered in a fixed order: by time for `obs`, by cruise for the
full-resolution `obs_ctd_full` and `obs_mets_full`, then by every other column. A later cruise
therefore takes the next numbers and leaves the earlier ones alone, and rebuilding unchanged data
gives the same ids. The release stops if any id is outside its dataset's block
(`calcofi4db::check_id_blocks()`, calcofi4db 4.43.0), and the release test checks the published
files the same way.

**Consumers:** every id changes once, in this release. From here an id changes only when its own
dataset's rows change, so it is still not a permanent identifier for a row: use `sample_key` with
the measurement, taxon and depth to follow a row across releases. Ids no longer start at 1 or run
without gaps across a table, and the largest `obs_id` is no longer the row count.

## Every published output is brought up to date with each release

The download zips, Darwin Core Archives, netCDF files and staged EDI packages are built by
notebooks that sit after the release test, and a release was cut without running them:
v2026.11.18 and v2026.11.25 were both promoted with the zips still built from v2026.11.14. They
are now a step of the deploy that follows every promotion (`scripts/publish_all.sh`, called by
`scripts/deploy_consumers.sh` before calcofi.io rebuilds). Each output is named for its content,
so a dataset the release did not change is checked and left as it is, and only a changed dataset
is rebuilt and uploaded. Creating or revising a package on EDI itself stays a person's decision.

# v2026.11.25

## Every dataset now says in plain words what it is, how it was collected and whether it continues

The record a release publishes for each dataset (`datasets.json`, now schema 1.2) gains a
`display` block: a plain name ("Fish Egg and Larva Counts" beside "Ichthyoplankton"), one line each
on how the samples were collected and how they were analysed and by whom, a collection method
(net tow, ship's pump, CTD sensors, water samples, underway sensors, visual survey, derived),
whether collection is `ongoing` or `ended`, a short description for a list, the notes a reader
needs before using the data, method references, and notes on individual columns. The record also
gains `browse`, the eleven groups calcofi.io/datasets shows as tiles, and
`attribution.associated_parties`, so a data provider or curator named beside the creators reaches a
page and not only EML.

These words were drafted by Betty Huang for calcofi.io on 18 to 21 November from each dataset's own
description and the CalOOS CalCOFI list, and were kept in the website's repository. They now live
with the rest of each dataset's metadata: the plain name, method and group in the ingest notebook,
the sentences in the dataset's `dataset_meta.yml` (where its provider can correct them through the
Sheet), and the vocabularies in `metadata/collection_method.csv`, `metadata/browse_group.csv` and
`metadata/browse_realm.csv`. Nothing in the data tables changes.

**Attribution corrected against the CalOOS CalCOFI list** (workflows#282): citations for the bottle,
CTD cast, CUFES and ichthyoplankton datasets; a licence where none was stated (`CC-BY-4.0` for
`calcofi_ctd-cast`, `calcofi_ctd-derived` and `calcofi_mets`; `CC0-1.0` for `swfsc_ichthyo` and
`swfsc_cufes`, which replaces `custom` on the latter); creators and contacts for the bottle and CTD
datasets, CUFES, ichthyoplankton, the mesopelagic fish and the Dungeness crab megalopae; and two
corrected email addresses. These came from the list and not yet from each provider, so the
question on each stays open and the dataset's page says so. The Farallon seabird and marine mammal
dataset gets a drafted citation, also with an open question.

Two short names change: `calcofi_dic` is "Dissolved Inorganic Carbon" (was "Carbonate Chemistry /
DIC") and `calcofi_mets` is "Underway Meteorology (METS)" (was "Underway Meteorological (METS)").

**Consumers:** `datasets.json` `schema_version` is `1.2`. The change is additive: `display` on every
dataset (each key null where nothing is declared), `browse` at the top level, and
`associated_parties` inside `attribution`. A reader that matches on `dataset_name_short` for
`calcofi_dic` or `calcofi_mets` sees the new text.

## Fall cruise 2611: the three series left out on casts 37–53 are now in

The CalCOFI technicians posted a corrected `20-2611_CTDCast.zip` late on 2026-11-18 (Ben Gire),
with the column names the ship's Seabird processing had mangled put right. v2026.11.18 left
`dynamic_height`, `potential_temperature_2` and `specific_volume_anomaly` off casts 37–53 at the
provider's request; this release carries all three on all 53 casts. Cruise `2026-11-33P4` goes
from 113,983 to 116,337 headline observations (`obs_env`): `dynamic_height` and
`specific_volume_anomaly` each go from 2,703 rows on 36 casts to 3,880 on 53. `obs_ctd_full`
goes from 1,614,109 to 1,646,545 rows for the cruise, where `potential_temperature_2` now also
covers every cast. No value published in v2026.11.18 for the cruise changed (compared row by
row on cast, measurement and depth). The tier is still `preliminary_with_bottle`, with no
nutrients yet.

## `sio_cetacean-sightings` (held): the fourth preview reads the lab's 2026-11-18 delivery

No public table changes. The ingest reads the Scripps Whale Acoustics Lab's repository at commit
`44019d2` (Michaela Alksne, 2026-11-18): 5,425 on-effort sightings on 3,431 segments over 78
cruises (5,090 and 3,241 before), with sightings an earlier timestamp-format problem had dropped
restored (CC2009-11 and CC2010-07 among them; Q25). Times are converted to UTC with the lab's own
per-cruise `UTC_offset_h` (−8 PST, −7 PDT; Q04), which replaces `cruise_utc_offset.csv`: 305
sightings and 161 segments on 8 cruises move by one hour. One behaviour codebook now covers every
year, and the two behaviours the CountCOFI app wrote as text are codes (Q31); four values stay
outside it, unpublished. 5,318 sightings are placed at the animal (4,996 before) and 107 stay at
the ship. The lab's visual observation protocol (PDF) joins the archived sources. Seven provider
questions are answered; the publish decision, licence and citation (Q15, Q01, Q02) wait on the PIs,
and three new questions (Q32–Q34) cover the November daylight-saving offsets, pre-2016 secondary
behaviour codes and four restored sightings. The held dataset's NULL-`cruise_key` ratchet goes from
64 to 80 segments: the restored effort on the two cruises the crosswalk cannot yet key (CC2023-03,
CC2024-07).

# v2026.11.18

## Fall cruise 2611 grows from 36 to 53 casts: lines 83.3 and 80, without three Seabird-derived series on the new casts

The CalCOFI technicians re-issued `20-2611_CTDCast.zip` on 2026-11-18 (Ben Gire) with the
preliminary bottle-corrected casts 1–53, 31 October to 10 November. The 17 new casts (37–53, 7–10
November) finish line 83.3 offshore to station 90 and inshore to 39.4, run line 80 from station
100 to 51, and add 81.8 46.9 and 81.7 43.5. Cruise `2026-11-33P4` goes from 80,945 to 113,983
headline observations (`obs_env`, 37 measurement types) and from 1,133,895 to 1,614,109 in
`obs_ctd_full`. `calcofi_ctd-derived` gains the same casts' `sigma_theta_ave`, `spiciness0` and
`buoyancy_n2` (7,996 to 11,473 rows for the cruise). The tier is still `preliminary_with_bottle`,
with no nutrients yet.

**Left out on casts 37–53, at the provider's request.** For these casts the ship's Seabird
processing mangled several column names, so the file carries no `dynamic_height`,
`potential_temperature_2` or `specific_volume_anomaly`. Ben Gire advised against publishing until
a corrected file is posted, and Rasmus Swalethorp asked that the cruise be ingested with these
components left out in the meantime. The release carries none of the three on casts 37–53 and
fills nothing in for them. The derived values the file does carry for those casts were checked
against TEOS-10 from the casts' own temperature, salinity and pressure. On all 53 casts,
`potential_temperature_1` agrees to within 0.0003 °C and `sigma_theta_1` to within 0.012 kg/m³,
and the oxygen saturations match the sensor oxygen. They ship as published. The corrected file
will be ingested the same way when the technicians post it.

The re-issue also refits the corrections on casts 1–36 over more bottles. Corrected salinity
moves by at most 0.0018, the averaged station-corrected oxygen by at most 0.015 mL/L
(0.68 µmol/kg), and the cruise-corrected chlorophyll estimate by up to 0.027 µg/L. No flag
changes. As before, dynamic height stays downcast only for this cruise, because it is blank on
every upcast in the source.

No other cruise changed in `obs_env` or `calcofi_ctd-derived`: every other cruise × measurement
type has the same row count, sum and flags as v2026.11.14. In `obs_ctd_full`, one 1 m bin of
cruise 2006-04 drops out (cast `0604_014u`, 403 m), in five station-corrected series (oxygen,
and the nitrate estimate). The source writes that bin twice, and only one copy carries those
series. The ingest's de-duplication cannot tell the copies apart, so which one survives can
differ between runs (workflows#278).

## Published files are content-addressed, as the release's tables are

No table changes. The four publishers (download zips, CF netCDF, EDI staging, Darwin Core
archives) now store each file once per distinct content, as the release stores its Parquet:
identity is a `content_hash` over the dataset's rows, its metadata record and a pinned format
version (calcofi4db 4.41.0, `CC_PUBLISH_FORMAT`), the path carries it
(`…/{dataset_key}/{content_hash[1:24]}/`), and a file names the release its content first
appeared in (`since`). A release that leaves a dataset alone only lists the existing file;
nothing is re-uploaded or deleted. Bucket staging for EDI and OBIS is now opt-in
(`CALCOFI_PUBLISH_EDI_STAGE`, `CALCOFI_PUBLISH_DWCA`), like the zip and netCDF uploads.

## Download bundles: every dataset as zips a researcher can open

No table changes. A new publisher, `publish_to-zip.qmd`, writes for every dataset one zip per
format (CSV for every dataset, an Excel workbook where every table fits an Excel sheet,
Parquet), each holding the dataset's own rows of every table it needs to be used alone, with
`site_key`, `line`, `station`, `scientific_name`, `common_name` and `units` beside their keys,
and a README, the dataset's and the release's citation, its licence and a column dictionary. They
stage at `gs://calcofi-db/publish/zip/{dataset_key}/` with a manifest beside them, and from this
release on `datasets.json` carries each as a `kind = "bundle"` distribution (calcofi4db 4.40.0):
the newest built, since the publisher runs after the release.

## `sio_cetacean-sightings` (held): the third preview reads the lab's final 2004–2025 files

No public table changes. The Scripps Whale Acoustics Lab published its final QA/QC'd visual-survey
product on 2026-11-13 (Michaela Alksne, a private GitHub repository the ingest reads at a pinned
commit through `libs/download_sio_cetacean_sightings.R`): 5,090 on-effort sightings on 3,241
segments over 78 cruises, with the lab's code list, data dictionary and field manual. The signed
angle off the bow (`sight_brng`) and the perpendicular distances are now computed for every year,
so 4,996 sightings are placed at the animal (4,150 in the second preview, where 2022–2025 stayed at
the ship; Q30). Behaviour is published from the lab's codebook as `obs_attribute` `behavior`
labels (Q03), the sea otter (`EL`) is keyed, and nineteen provider questions are settled by the
files and Michaela's note of 2026-11-09. The held dataset's NULL-`cruise_key` ratchet goes from 66 to 64 segments (no segment is
misdated any more). The private candidate (root `ducklake-preview-sightings`) is rebuilt from
these files with the Farallon cut, under a new preview token.

# v2026.11.14

## Conditions on density surfaces: a new `isopycnal` table and its baseline in `climatology`

Rasmus Swalethorp asked (2026-11-12 and -13) for conditions and their anomalies on sigma-theta
surfaces at the 1 m resolution: below the mixed layer an anomaly at a fixed depth is mostly the
pycnocline moving up or down, and on a density surface that displacement is the surface's depth,
while what is left in temperature, salinity, oxygen or nitrate is a change in the water itself. The
new core table **`isopycnal`** holds, for every CTD down cast and each of his 18 surfaces (24.0 to
27.0 kg/m³ by 0.2, plus 25.5 and 26.5, near the cores of the California Current and Undercurrent),
the depth of the shallowest crossing and the temperature, salinity, oxygen, estimated nitrate and
spice there, one row per cast × surface × type. Every cast and surface keeps its depth row with a
`status`, so a surface that outcrops (`at_surface`) or is never reached (`not_reached`) is not
mistaken for a missing cast. The types are `iso_*` (`iso_depth_m`, `iso_temperature_ave`, …), never
an `obs` series. The table is built at release by `calcofi4db::build_isopycnal()`, which calls
`calcofi4r::cc_isopycnal()`, the one implementation of the rule, on the assembled `obs_ctd_full`.

Its baseline is in the one **`climatology`**, by the depth bins' rules (station, the cruise's month
and season, 1993–2013, at least 5 cruises; every cast's value enters the mean): cells with
`depth_bin` NULL and the surface in a new column **`sigma_theta`**, appended last and NULL on every
other row. No existing row changed, and no reader of a depth bin or a per-cast cell can meet a
surface cell, since only the `iso_*` types carry one (gated in the release and its tests).
`calcofi4r::cc_isopycnal_anomaly()` (1.34.0) subtracts it when it is the baseline asked for.

**Consumers:** `climatology` has one more column (`sigma_theta`) and six more measurement types;
its key is now `dataset_key, site_key, month, depth_bin, measurement_type, sigma_theta`.

## A CTD cast holds one value per depth again: 46,447 doubled cast-depths in 11 cruises resolved

v2026.11.09 and v2026.11.12 carried 46,447 cast-depths in 11 cruises of `calcofi_ctd-cast` with two
rows for one measurement type, in `obs_ctd_full` and in the thinned series of `obs_env` (ctd-cast
question Q47, CalCOFI/workflows#134). The doubling was inside the source archives, and each case is
now read by Rasmus Swalethorp's answer (2026-11-13):

- **2015-01 (1501NH), 43,253 cast-depths of 112 casts.** calcofi.org's archive keeps the
  dual-sensor casts in `db_csv/dualTCO/`, the single-sensor casts in `db_csv/singleTCO/`, and their
  union in a top-level file whose times are written to the minute, so the two copies of a
  dual-sensor cast were never matched. The ingest reads every cast of `dualTCO/` and, from
  `singleTCO/`, the casts `dualTCO/` lacks; the top-level file is not read. The values are the
  same, except 113 PAR bins where the top-level file wrote three significant figures (largest
  change 2.0 µE/m²/s at 1,540), and the dual-sensor casts' times now carry their seconds.
- **1995-04 (9504NH) and 1995-10 (9510NH), 807 and 2,189 cast-depths.** The extra shallow casts in
  `RalfCasts/` (4) and `GoerickeExtraCasts/` (8), about two hours after the regular cast at the same
  station, were filed under the regular cast's number and merged into its sample. They stay, each a
  cast with its own key: the cast number takes a `b` before the direction letter
  (`calcofi_ctd-cast:cast:9504_010bd`), so 1995-04 has 130 casts and 1995-10 has 148 (122 and 132
  before). Their comparison with the regular cast at the same depths went to the provider.
- **A depth bin written twice within one cast** (2020-07 cast 004d, 177 bins; 2003-02 095u, 11;
  2002-04 013u, 4; 1995-07 064u, 2; one bin each in 1997-12, 2005-01, 2006-04 and 2023-07) is now
  averaged by the provider's flags: a value flagged 8 or 9 never enters an average with a good one.

Against v2026.11.12, every other cruise is unchanged, row for row. In the 11 cruises `obs_ctd_full`
loses 1,829,778 rows (the repeated copies) and gains 81,178 (the extra casts' bins under their own
keys), and `obs_env`'s CTD series loses 124,689 and gains 12,622. `ingest_calcofi_ctd-cast.qmd` now
stops on any repeated (sample, depth, type) in either table, in place of the per-cruise allowance it
had carried since v2026.10.01, and `test_release.qmd` checks `obs_env` for it.

**Consumers:** 24 new CTD `sample_key`s (12 extra casts, each direction) in 1995-04 and 1995-10.

# v2026.11.12

## The 1 m CTD table is whole again: 22 cruises had been published with most of their casts missing

`obs_ctd_full`, the supplemental table of 1 m CTD bins, was published short in v2026.11.05 and
v2026.11.09: for 22 cruises between 2015-04 and 2026-04 it carried 2 to 68 casts where there are
92 to 232 (`2015-11-32OC`: 2 of 140), so 47,189,291 of its 287,281,956 rows were missing. The
release had built the table whole; the loss happened on the way to the bucket. DuckDB 2.0.0 starts
another file for a partition once more than 100 are open, so 24 of the table's 143 cruises were
written as two or three files. Each was given the cruise's one path, the uploads overwrote each
other and the last, smallest file stayed. The catalog listed each of those 24 paths once per file
(169 objects for 143 cruises), so the two whole cruises among them, `1994-03-31JD` and
`2005-11-32NM`, were read twice. v2026.11.04 has the same repeated listings, but its objects are
whole: every row is there, and those 24 cruises' rows are read two or three times. v2026.10.30 and
earlier are right. No other table was affected (`obs_env` has 96 partitions, below the limit), and
nothing upstream was lost: the staged ingest output matches the release export row for row.

This release publishes one object per cruise again (calcofi4db 4.38.0: the export keeps every
partition open for the write and stops unless each holds exactly one file; `release_objects()`
and `freeze_plan()` stop on a second file or a repeated path). It replaces the 22 short objects in
the shared store, where their content, and so their path, is unchanged: the upload step now
re-uploads an object the plan would reuse when its size in the bucket differs from what the
previous catalog recorded. Because v2026.11.05 and v2026.11.09 point at the same objects, they now
read whole cruises too, though their catalogs still list those 24 paths two or three times.

`test_release.qmd` now checks every table in the catalog, supplemental ones included, before
promotion: the paths are unique, a partitioned table has one object per partition value, and the
rows in the published objects' parquet footers equal the catalog's `rows`
(`check_release_objects()`). Against v2026.11.09 as published it fails those three checks for
`obs_ctd_full` and passes the other 75. The CTD derived-products ingest applies the same check
before it falls back to the published table.

**Consumers:** read `obs_ctd_full` from this release, or pass `refresh = TRUE` to
`calcofi4r::cc_get_db()` if you opened v2026.11.05 or v2026.11.09 with `supplemental = TRUE`: the
cached connection holds the repeated file list. calcofi4r, calcofi4py and db-query now drop a
repeated path when they read a catalog.

## `sample_root` says which stage its data are at, so an app can label a preliminary cruise

`sample_root` gains `data_stage` as its last column (calcofi4db 4.37.0, `build_sample_root()`):
the root sample's own `sample.data_stage`, NULL where the dataset records none. Until now the
stage was only on `sample`, which the Explorer does not load, so it drew the preliminary fall
cruise with no label while the CTD transects app marked it. The release notebook's column-order
check accepts `hex7` followed by `data_stage`.

**Consumers:** additive. A reader that selects `sample_root` columns by name is unaffected; one
that relies on `hex7` being the table's last column should select by name instead.

# v2026.11.09

## Fall cruise 2611 grows from 11 to 36 casts: lines 93.3, 90 and 86.7, with 83.3 begun

The ship re-issued `20-2611_CTDCast.zip` on 2026-11-08 (Ben Gire, CalCOFI technicians) with
casts 1–36, 31 October to 7 November, covering lines 93.3, 90 and 86.7 and the first station of
83.3, against the 11 casts of v2026.11.05. Cruise `2026-11-33P4` goes from 24,986 to 80,945
headline observations (`obs_env`, now 37 measurement types) and from 347,634 to 1,133,895 in
`obs_ctd_full`; `calcofi_ctd-derived` gains the same casts' `sigma_theta_ave`, `spiciness0` and
`buoyancy_n2` (2,016,414 to 2,021,751 rows). The tier is still `preliminary_with_bottle`, with no
nutrients yet. No other cruise changed: every other cruise × measurement type of `calcofi_ctd-cast`
and `calcofi_ctd-derived` has the same row count, sum and flags as v2026.11.05.

The re-issue also revises casts 1–11, as the corrections are refitted over more bottles: corrected
salinity moves by at most 0.0009, the averaged station-corrected oxygen by at most 0.02 mL/L, and
the cruise-corrected chlorophyll estimate by up to 0.23 µg/L. `dynamic_height` and
`specific_volume_anomaly` arrive for casts 1–11, which had shipped without them. On cast 7's
upcast the ship has flagged the primary temperature, salinity and oxygen sensors 9 from 1–24 m, so
the averaged oxygen there rests on the secondary sensor alone and rises by up to 64 µmol/kg.

Two gaps come from the source and are left as they are: dynamic height and its flag are blank on
every upcast in this file (the technicians will address the cause later), so `dynamic_height` is
downcast only for this cruise; and cast 36 (83.3 51) has bottle salts only, so it carries no
station-corrected oxygen or chlorophyll.

## Two held datasets reach their private previews: CCE-LTER size-fractionated chlorophyll and NOAA's CTD casts

No public table changes. `cce-lter_chl-size-fractionated` (workflows#155) and `swfsc_ctd-noaa`
(workflows#154) are staged and held (`in_release: false`) until their providers decide from a
private preview, so this section describes what the preview candidates carry and what the
public release gains in validation. The depth-vs-seafloor ratchet (`DEPTH_SEAFLOOR_OVER_HELD`)
now carries a baseline for each: 13 of the 422 chlorophyll casts are 0–100 m integrations at
three stations whose GEBCO 2025 floor is 56–84 m (CCE-LTER question Q05, the provider's call
on whether the integration stopped at the bottom bottle), and eight of the 886 NOAA CTD casts
have a deepest standard depth 12–250 m below the GEBCO floor (SWFSC question Q06, Ed Weber:
position or filled depths). A public release that carried either dataset with more such casts
than its baseline would stop at `depth_coverage`; neither count can grow silently.

**Consumers:** nothing changes for a consumer of the public release; both datasets stay
absent from `catalog.json` until consent is recorded.

## `sio_cetacean-sightings` (held): the second preview candidate carries `sample_track` and the Farallon cut

No public table changes. The second private preview of the Scripps Whale Acoustics Lab's visual
sightings (root `ducklake-preview-sightings`) is cut from the sightings shard rendered on
2026-11-06 and from a Farallon shard rendered with the marine-mammal cut, passed to
`scripts/preview_candidate.sh` through `CALCOFI_CAND_OVERRIDE`, so the lab sees the two surveys as
they would stand together once theirs is released: the effort segments and the ship-to-animal
sight lines as `sample_track` paths, every placed sighting at the animal's position, the four
sighting attributes, the lab's source files beside the notebook, and no Farallon marine mammal on
a cruise the survey covered. Both rules are described under v2026.11.05 below (the entries were
written before that release was cut and were promoted with it, though neither reached its
tables): the public release still has no `sample_track` table and still carries every Farallon
marine mammal, and will until the lab's consent is recorded and the dataset is un-held. The
Explorer gained an Effort layer (`effort=on`, CalCOFI/explore#45) that draws the segments and
sight lines of a release that has `sample_track`, and stays disabled on one that does not.

**Consumers:** nothing changes for a consumer of the public release.

# v2026.11.05

## The fall 2026 cruise reaches the database from the ship: CalCOFI 2611, lines 93.3 and 90, as posted

Rasmus Swalethorp posted `20-2611_CTDCast.zip` to the Shared Drive on 2026-11-04 from the fall
cruise (R/V Sally Ride, `2026-11-33P4`): the bottle-merged 1 m-binned files of the first 11
casts, line 93.3 from station 26.7 to 50 and line 90 from 60 to 80, occupied 31 October to
2 November, so the CTD team can show the new data at its media webinar on 11 November. The file is
a preliminary, bottle-merged drop (`data_stage = preliminary_with_bottle`: temperature, the
corrected salinity and oxygen pair averages, fluorescence-based chlorophyll, the bottle salinity
and oxygen; no nutrients and no corrected nitrate yet), and its name is the one calcofi.org uses
for raw-cast archives, which the ingest never unzips. `ingest_calcofi_ctd-cast.qmd` now classifies
a Shared-Drive-only archive by its contents (an archive whose members are `_CTD_` / `_CTDBTL_`
`NNN-NNN[DU].csv` files is a preliminary drop whatever its name; workflows#247) and reads a cruise
code without its ship suffix from the CSV's `Study` column (`2611SR`). The weekend update (lines
90 and 87) and the later processing stages replace or extend it the same way (ctd-cast Q51 asks
how they will be posted). The CTD-derived products that need only what the file carries (the
mixed-layer depths, the chlorophyll maximum and integral, sigma-theta and spiciness, the hypoxic
boundary depths, the pycnocline and N²) are computed for these casts; the nitracline waits on the
nutrients. 11 casts to 517 m, 24,986 observations of 35 measurement types in `obs_env`, 257 of
them carrying the provider's flag 9; `calcofi_ctd-cast` now holds 9,872 casts with observations
on 143 cruises, the latest at 2026-11-02 09:19 UTC.

## The all-zero cruise-corrected nitrate of 2301, 2304, 2307 and 2411 is flagged questionable

Rasmus Swalethorp decided ctd-cast Q48 (email 2026-11-04): where every value of a cruise's
cruise-corrected nitrate is 0, the deep ones included, the correction is clearly an error, so
`est_nitrate_cruise_corr` on `2023-01-33UD`, `2023-04-3322`, `2023-07-33P4` and `2024-11-33P4`
carries quality code 8 (questionable) from `metadata/calcofi/ctd-cast/flag_overrides.csv`, applied
at the ingest: kept, excluded by default (`qual_ok = FALSE`), and restored when those cruises are
reprocessed with Kraken. 246 rows on 26 casts in `obs_env` (15 / 147 / 55 / 29 by cruise), the
same rows that were released unflagged through v2026.11.04.
The partly-zero cruises 2105, 2111 and 2504 stay as published, and the 2000-10 / 2001-07
cruise-corrected chlorophyll stays in, unflagged (Q49). The station-corrected nitrate is unaffected.

## A new dataset, staged not released: `swfsc_ctd-noaa`, NOAA's additional CTD casts on CalCOFI cruises, 2002–2014

`ingest_swfsc_ctd-noaa.qmd` ingests the NOAA SWFSC ERDDAP table `erdCalCOFINOAAhydros`
(CalCOFI/workflows#84): 886 CTD casts with 27,791 `obs` of temperature, salinity and dissolved oxygen
at standard depths. The source says its oxygen and salinity are mostly uncalibrated, so the values are
filed under calcofi_ctd-cast's uncorrected sensor-1 types (`temperature_1`, `salinity_1`,
`oxygen_ml_l_1`). 349 casts are held out because they are the same casts CalCOFI already publishes
calibrated (a `calcofi_bottle` or `calcofi_ctd-cast` cast at the same station within 6 h; Q01). It is
**held out of the release** (`in_release: false`) pending the provider's answers on suspect values
(Q02) and the citation (Q04).

What ships is registry content only: the `_source_datasets` of `temperature_1`, `salinity_1` and
`oxygen_ml_l_1` now also name `swfsc_ctd-noaa`.
## A new dataset, staged not released: `cce-lter_chl-size-fractionated`, size-fractionated chlorophyll a, 1994–1996

`ingest_cce-lter_chl-size-fractionated.qmd` ingests the CCE-LTER EDI package `knb-lter-cce.249.3`
(Marine Life Research Group, M. Mullin; doi:10.6073/pasta/02183db3ad041992304d26757f1b25f9;
CalCOFI/workflows#84): 422 station occupations on 12 CalCOFI cruises, each a chlorophyll a value
integrated over 0–100 m, total and ≥ 8 µm. The source gives only the cruise and the station, with the
line rounded to a whole number (`087.0` for 86.7), so `station_crosswalk.csv` maps each to its
official station and the time and position come from that station's `calcofi_bottle` cast. It is
**held out of the release** (`in_release: false`) until the provider confirms that cast is the right
one (Q01).

What ships is registry content: `measurement_type` gains `chl_a_int_100m` and
`chl_a_gt8um_int_100m` (mg/m², `valid_min = 0`).
## Seasons are DJF/MAM/JJA/SON and a cruise's month is its median cast date

Through v2026.10.30 every anomaly, the Explorer's season filter and the seasonal baseline keyed
on the month the cruise's `cruise_key` designates (`YYYY-MM`) and on calendar quarters (Q1
Jan–Mar … Q4 Oct–Dec), so June sat in spring with April and a July cruise's 30 June stations
could only be kept together by the key. Rasmus Swalethorp asked (2026-10-16) that the quarters
match the seasons, winter being December–February, and that a cruise's month come from its dates
rather than its ID, which "was established prior to delays, and sometimes being based on the
month that the cruise started and other times which month was mostly covered"; Ben Best proposed
(2026-10-20) the meteorological seasons with **December counting toward the following year's
winter** and the **median cast date** of each cruise as its month, and Rasmus agreed
(2026-10-27). Both are in this release.

`cruise` gains `date_median` (the median datetime of the cruise's root samples), `month_median`,
`season` (`DJF`, `MAM`, `JJA`, `SON`) and `season_year` (the year of that date, plus one for
December, so Dec 2025 + Jan–Feb 2026 is winter 2026), written by
`calcofi4db::add_cruise_median_date()` (4.34.0). The `climatology` is built on `month_median`
(`build_climatology(cruise_tbl = "cruise")`), `obs_env` / `obs_bio` `year` and `quarter` are the
cruise's median year and season, and both append `cruise_month` and `season_year` after `hex7`.
A cruise with no dated sample keeps its key's month. Measured on v2026.10.30: of the 868 cruises
in `cruise` (847 with a dated sample), 59 centre on a month other than their key's (25 on the
month before, 34 on the month after; `1981-02-31JD` on 1 March, `2025-04-3322` on 31 March),
and 12 of those change season under DJF. For the CTD headline temperature (`temperature_ave`) the
monthly baseline keeps 21,684 of 21,690 cells (3 gained, 9 lost; 14,211 cells change their
cruise count, by 0.043 °C on average and 0.9 °C at most) and the share of post-2013 values with a
monthly normal moves from 85.8 % to 83.6 % (a cruise that centres on the month beside its key's
now looks up that month, which is thinner on some lines) while the seasonal normal covers 91.1 %
either way; for bottle `temperature` the monthly cells go from 11,232 to 11,511 (348 gained, 69
lost), the monthly coverage from 76.7 % to 77.0 % and the seasonal from 89.9 % to 91.0 %.

**Consumers:** `quarter` on `climatology`, `obs_env` and `obs_bio` is redefined — 1 = DJF,
2 = MAM, 3 = JJA, 4 = SON (it was 1 = Jan–Mar … 4 = Oct–Dec) — and the `season_*` baseline is
pooled by these seasons; a December cruise's `quarter` is 1 and its `season_year` the year after.
Read a cruise's month from `cruise.month_median` (or `obs_env.cruise_month`), never from
`substr(cruise_key, 6, 2)`. New columns: `cruise.date_median`, `cruise.month_median`,
`cruise.season`, `cruise.season_year`; `obs_env` / `obs_bio` `cruise_month`, `season_year`. The
Explorer, ctd-transects and calcofi4r (`cc_climatology(season = TRUE)`, `cc_anomaly()`,
`cc_cast_anomaly()`) read the new columns from this release on and label the seasons Dec–Feb,
Mar–May, Jun–Aug, Sep–Nov. `test_release.qmd` asserts the `cruise` columns, that a December
cruise is DJF of the following year, that `obs_env`'s `quarter` / `cruise_month` / `season_year`
match its cruise, and that CalCOFI 2607 is still summer.
## July 2009 ship code corrected on the three CCE-LTER CalCOFI bottle datasets (held)

`cce-lter_toc` (621 samples), `cce-lter_poc-pon` (254) and `cce-lter_hplc-pigments-calcofi` (254)
carry the CalCOFI bottle database's cruise id for July 2009, `2009-07-14-C-31M4` (MCARTHUR, out of
service since 2003), and keyed those samples to a derived `2009-07-31M4` beside SWFSC's
`2009-07-33MH` (MCARTHUR II) at the same stations within 24 h, which check 11 of
`check_cruise_key_integrity()` stopped at the 2026-11-04 preview candidates. The registry row in
`metadata/cruise_ship_corrections.csv` that already corrects the bottle, picoplankton and DIC
datasets now lists these three, each ingest calls `correct_cruise_ship()` before keying cruises, and
the samples key to `2009-07-33MH` (toc Q08, poc-pon Q07, hplc Q08). All three stay
`in_release: false`; the correction reaches a release only through their private previews until
their consent questions are answered.

## `sio_cetacean-sightings` (held): every effort segment becomes a path and every sighting is placed at the animal

The second private preview of the Scripps Whale Acoustics Lab's visual sightings (Ben, 2026-11-06,
after the lab's review of the first on 2026-11-05) publishes what the first kept as midpoints and
ship positions. A new core table **`sample_track`** (calcofi4db 4.35.0) holds one row per sample
whose event is a path on the sea surface: each of the 3,165 on-effort segments as an
`effort_segment` (beginning, middle and end in position and time, the lab's `SegmentLength_km` as
`length_km`, a start-to-end `LINESTRING`; its `sample` row keeps the great-circle midpoint as its
point), and for each placed sighting a `sight_line` from the ship's position to the animal's. A
sighting's `sample` point is now the **animal's position**, placed by coordinate geometry
(`cogo_true_bearing()`, `cogo_destination()`) from the ship's position, the lab's angle off the bow
and side, and the radial distance (the binocular-reticle distance or the recorded distance,
whichever reproduces the lab's perpendicular distance): 4,150 of the 4,961 sightings are placed
and 811 stay at the ship's position (no bearing or no distance; `position_method`). Four
`obs_attribute` types join the group-size range and calves on every counted sighting:
`perp_distance` (m, the lab's own, withheld on the 13 sightings where it was computed from the
horizon distance, Q27), `radial_distance` (m), `sighting_angle` (degrees off the bow, the side in
`bin_label`) and `beaufort`; 35,098 attribute rows. The lab's three source files and the
inspection files (segments, placed sightings and sight lines as GeoJSON) are archived to
`gs://calcofi-files-private/archive/sio/cetacean-sightings/` and served beside the preview's
notebook as `src/`. Questions Q16–Q29 are added to the dataset's register (the lab doc of
2026-10-08, the horizon distance, the sightings far from their segment, and the publication of the
geometry). `release_database.qmd` assembles `sample_track` from the shards with the core, checks
its key against `sample`, and exports it with the default set; a public release has the table only
once a dataset with paths is released.

## Farallon's marine mammals are cut on the cruises the SIO cetacean survey covers, once that survey is released

`farallon_bird-mammal` (Farallon Institute's seabird and marine-mammal strip transects) and
`sio_cetacean-sightings` (the Scripps Whale Acoustics Lab's line-transect cetacean survey) ride the
same CalCOFI cruises with independent observer teams, so from the start of the SIO survey a
cetacean group can be logged by both and summing the two datasets counts it twice. Decided
2026-11-06 after the 2026-11-05 meeting with the lab: `ingest_farallon_bird-mammal.qmd` drops
Farallon's marine-mammal observations (species of ERDDAP `type` mammal) on the cruises where the
SIO survey has effort segments, **by whole cruise** (the distinct `cruise_key` of the survey's
`sample_track` paths). Farallon's birds, fish and turtles, its transects (`sample`) and its mammals
on every cruise the survey did not sail are kept. The rule is gated: it applies only when
`sio_cetacean-sightings` is `in_release: true`, so while that dataset is held this release's
Farallon rows are unchanged; `CALCOFI_FARALLON_CUT_COVERED=1` applies the cut for a review render
or a private preview candidate (`scripts/preview_candidate.sh` takes the re-rendered shard through
`CALCOFI_CAND_OVERRIDE`), and the notebook now depends on the sightings ingest. A render with the
flag against the sightings shard of 2026-11-06 (effort on 73 cruises, 2004-07-13 to 2025) cut
2,266 source observation rows on 35 cruises, which is 2,048 `obs` headline rows (69,661 → 67,613)
and 2,266 `obs_attribute` rows (87,813 → 85,547). It kept 3,410 mammal rows: 3,240 on the cruises
before the survey began and 170 on the five cruises since that the survey did not sail
(2005-04-31JD, 2010-04-31FN, 2011-04-3322, the 2011 Fronts cruise with no `cruise_key`, and
2012-08-32I1, the 2012 Fronts cruise). The notebook's table lists every Farallon cruise with marine
mammals that is covered or sailed since the survey began. Asserted at render time: non-mammal rows
are never cut, no mammal on an uncovered cruise is cut, no mammal remains on a covered cruise when
the cut applies, and the row count is unchanged when it does not. A render without the flag staged
`sample` / `obs` / `obs_attribute` with the same content hashes as before.

# v2026.11.04

## Hypoxic boundary depths, the nitracline, the pycnocline and N² join the CTD-derived products

`calcofi_ctd-derived` adds, per cast, the three **hypoxic boundary depths** of the CTD team's
definition (Rasmus Swalethorp, 2026-09-24): the shallowest depth at which the station-corrected
oxygen pair average falls to 2.4 mL/L (`hypoxic_depth_24`, the mild boundary), 1.4 mL/L
(`hypoxic_depth_14`, the hypoxic boundary) and 0.5 mL/L (`hypoxic_depth_05`, the severe
boundary, the core of the oxygen minimum zone), each interpolated between the 1 m bins that
bracket it; the oxygen minimum can sit mid-profile, so the depth is always the shallowest
crossing. These replace the 60 µmol/kg "OMZ depth" proposed on 2026-10-20. The **nitracline
depth** (`nitracline_depth`) is where nitrate reaches 1 µmol/L by the same rule, on the
bottle-fitted sensor estimate `est_nitrate_sta_corr`; `calcofi_bottle-derived` publishes the
same key from the bottle database's own nitrate at the bottle depths (the team's bottle-era
rule, D_NClineDepth.m: linear interpolation between the samples above and below). The
**pycnocline depth** (`pycnocline_depth`) is where the buoyancy frequency squared N² (TEOS-10
`gsw_Nsquared`, a 10 m running mean) is greatest between 10 and 200 m, with that maximum
(`buoyancy_n2_max`), after the team's F_PycnoclineDepth.m (Fiedler et al. 2013) modernised with
TEOS-10; N² itself is published at every CTD depth (`buoyancy_n2`) for the transect plotter. A
profile already past a threshold at its first bin counts only when that bin is within 20 m of
the surface; a cast that never crosses has no row. Every rule is a tested calcofi4db 4.32.0
function (`profile_threshold_depth()`, `ctd_hypoxic_depth()`, `ctd_n2()`, `ctd_pycnocline()`),
applied to final and preliminary-with-bottle casts after the provider's flags. Each per-cast
key but `hypoxic_depth_05` (too few 1993–2013 casts reach the 0.5 mL/L core on a station-month)
has a 1993–2013 baseline in `climatology`, so the Explorer and ctd-transects show its anomaly
like the mixed-layer depth's. The one choice that is ours, the 10 m running mean on N² in
place of the draft script's smoothing spline, is CTD-derived question Q11; the implemented
definitions are Q10.

**Consumers:** seven new measurement keys (`hypoxic_depth_24`, `hypoxic_depth_14`,
`hypoxic_depth_05`, `nitracline_depth`, `pycnocline_depth`, `buoyancy_n2_max` in
`sample_measurement`; `buoyancy_n2` in `obs_env`); `nitracline_depth` is published by two
datasets, filter on `dataset_key`.
## A new dataset, staged not released: `cce-lter_poc-pon-cce-region`, POC and PON on CCE-LTER Process cruises, 2006–2024

`ingest_cce-lter_poc-pon-cce-region.qmd` ingests the CCE-LTER EDI package `knb-lter-cce.104.13`
(Aluwihare, doi:10.6073/pasta/9feb1de01eb3795e7ea39a8b7ba325e6, CC0 1.0; CalCOFI/workflows#84):
3,216 samples (3,159 Niskin bottles and 57 underway surface samples) with 6,432 `obs` of `poc` and
`pon`, the types `cce-lter_poc-pon` registers. Process cruises follow water parcels rather than the
CalCOFI grid, so these samples carry no `cruise_key` and no `site_key`; each still gets a `grid_key`
from its position. The `cruise_key` integrity ratchet records that as the dataset's baseline (all
3,216 root samples, reached only in a private preview). It is **held out of the release**
(`in_release: false`) until the provider answers the questions on the 76 held-out rows (Q02–Q04) and
agrees to publication (consent Q06).

What ships is registry content only: the `_source_datasets` of `poc` and `pon` also name
`cce-lter_poc-pon-cce-region`. The holding's catalog abstract, which had described a nitrate
stable-isotope dataset, is replaced by the EDI package's own (Q01).
## The bottle provider's answers of 1–3 November: salinity of 2021-05 and four 2020-07 bottles, nitrate of 1976-02, and cast 24415

Rasmus Swalethorp answered ten `calcofi_bottle` questions and two `calcofi_ctd-cast` ones in
comments on the provider question Sheet (1 and 3 November); each is recorded verbatim in
`questions.csv`. The ones that change data are rows of two new registries in
`metadata/calcofi/bottle/`, applied by `ingest_calcofi_bottle.qmd` § Apply Provider Answers
(`libs/bottle_answers.R`, tested), so every decision is visible in a diff and restored by
deleting its row. Measured against v2026.10.30:

- **Flagged 8 (suspect), values kept** (`qual_overrides.csv`; excluded by `cc_qual_ok_sql()` /
  `qual_ok`): every `salinity` of cruise 2021-05-3322, whose column holds sigma-theta (Q13;
  918 values), the salinity of two unflagged 2020-07-33P4 surface bottles 0.2–0.7 off the CTD
  (Q17; bottles 889874 and 890872), and every `nitrate` of 1976-02-31AX (Q14; 78 values, after
  the declared `valid_max` of 60 µmol/L had already removed six). 998 codes change; no value
  changes. The two 2020-07-33P4 50 m salinities of Q13 (bottles 891039 and 891075, beside
  temperatures of 99.0 and 56.9 °C) carry the flag in the registry but were already removed
  with their impossible temperatures.
- **Removed** (`sample_exclusions.csv`): bottle cast 24415 (1986-03-32NM, station 075.0 040.0),
  placed on land near Paso Robles (Q15): 1 cast and 17 bottles from `sample`, 247 `obs`,
  5 `sample_measurement` rows.
- **`calcofi_bottle-derived`** no longer withholds 2021-05-3322 by name: its flagged salinity
  keeps it out by the flag rule (Q03), as before; the two Q17 bottles and cast 24415 lose their
  spice and TEOS-10 sigma-theta (19 rows of each type).
- `metadata/measurement_qual.csv` documents bottle code 4 as a value zeroed at or below the
  detection limit, or negative (Q16); it stays a usable code.
- **The licence of `calcofi_bottle` is now CC-BY-4.0** (Q10), and `calcofi_bottle-derived`
  inherits it (its Q01).

## A new dataset, staged not released: `cce-lter_hplc-pigments-calcofi`, HPLC pigments on CalCOFI cruises, 2002–2023

`ingest_cce-lter_hplc-pigments-calcofi.qmd` ingests the CCE-LTER EDI package `knb-lter-cce.316.1`
(Goericke, Stukel, Dovel; doi:10.6073/pasta/99e2bad73df5fd4890237d31415820b8, CC0 1.0;
CalCOFI/workflows#84): 9,136 Niskin bottle samples with 154,459 `obs` of chlorophylls and carotenoids
(µg/L). Samples were analysed by the Goericke Lab (SIO) through 2014 and by Horn Point Laboratory
(UMCES) since, and the provider's own comparison finds some pigments not comparable between the two,
so each lab's values get their own types; which can be joined is left to a `variable` crosswalk. The
provider's per-sample QC flag is published as `measurement_qual`. It is **held out of the release**
(`in_release: false`) until the provider answers the questions on held-out rows (Q01, Q02, Q04) and
which QC flags a user should exclude (Q06). The catalog holding `cce-lter_hplc-pigments` (EDI 72,
Process cruises) is a different table and stays a holding.

What ships is registry content:

- `measurement_type` gains 44 types, `hplc_{pigment}_sio` and `hplc_{pigment}_umces` (µg/L,
  `valid_min = 0`; `metadata/cce-lter/hplc-pigments-calcofi/pigment_columns.csv` maps each source
  column).
- `measurement_qual` gains the code set `hplc-pigments-calcofi` (0 no flag, 1 TChl a ≤ 0,
  2 accessory-pigment ratio, 3 HPLC vs fluorometer mismatch). `calcofi4r`'s `CC_QUAL_EXCLUDE` does
  not list the dataset yet, so no flag is excluded by default until Q06 is answered.
- `ship_renames.csv` gains CCE-LTER's code `33SH` → NODC `3322` (Bell M. Shimada, 2021-05).

## A new dataset, staged not released: `cce-lter_toc`, total organic carbon on CalCOFI cruises, 2008–2017

`ingest_cce-lter_toc.qmd` ingests the CCE-LTER EDI package `knb-lter-cce.253.3` (Aluwihare,
doi:10.6073/pasta/ba2ce7e921448a75372109d9f2f5cab2, CC0 1.0), fetched and md5-pinned by
`libs/download_toc.R` (CalCOFI/workflows#84): 10,089 Niskin bottle samples with 10,147 `toc` obs
(µmol/L; a bottle analysed more than once keeps each analysis as its own obs). The source's
coefficient of variation is published as `measurement_prec` (standard deviation = TOC × CV / 100).
It is **held out of the release** (`in_release: false`) until the provider answers Q01: 13 values near
2,100 µmol/L, in the range of seawater inorganic carbon. Two exact duplicate rows are dropped and one
undated row is held out (Q05).

What does ship is one registry row: `measurement_type` gains `toc` (µmol/L, `valid_min = 0`,
`_prec_column` "TOC CV"; no upper bound).

Two bottles of the 2017-01 cast 37 sit 19 and 24 m below the GEBCO seafloor; they are published as
given and recorded as the dataset's held-out seafloor baseline (`DEPTH_SEAFLOOR_OVER_HELD`, Q06).
`libs/download_edi.R` now falls back to EDI's DataONE member node when PASTA refuses anonymous
access (every public call answered 403 "Public Access is not authorized" on 2026-11-04); the md5 pin
is checked on both routes.

## A new dataset, staged not released: `cce-lter_poc-pon`, particulate organic carbon and nitrogen on CalCOFI cruises, 2004–2023

`ingest_cce-lter_poc-pon.qmd` ingests the CCE-LTER EDI package `knb-lter-cce.54.10` (Goericke,
doi:10.6073/pasta/830ff22e75a9de5b493af48330e5fc4c, CC0 1.0), fetched and md5-pinned by
`libs/download_poc_pon.R` (CalCOFI/workflows#84): 17,397 Niskin bottle samples with 34,791 `obs` of
`poc` and `pon` (µmol/L). It is **held out of the release** (`in_release: false`) until the provider
confirms the proposed answers (bounds Q01, duplicated rows Q02, missing depths Q04). Four exact
duplicate rows are dropped and 12 rows held out (a bottle listed at two depths, and 10 with no depth).

What does ship is registry content:

- `measurement_type` gains `poc` and `pon` (µmol/L, `valid_min = 0`; no upper bound yet, Q01).
- `ship_renames.csv` gains CCE-LTER's code `32BH` → NODC `39C2` (Bold Horizon). CCE-LTER labels
  recent ships with CalCOFI's own codes (325S, 33SR, 33RL, 31OS, 32BH), so the notebook translates
  them to NODC by code before keying cruises; without that, 7,717 samples had no `cruise_key`.

## A private preview can include a held dataset

`release_database.qmd` can cut a candidate release into the private preview bucket
(`CALCOFI_RELEASE_BUCKET=calcofi-preview`, a staging-style run under `ducklake-preview/`) that
includes datasets every public release holds out (`CALCOFI_RELEASE_INCLUDE`), so a provider sees
their dataset on calcofi.io and in the Explorer behind a sign-in before agreeing to publish it. A
held dataset is refused for any public bucket. Public releases are unchanged; the first candidate
(2026-11-02) includes `sio_cetacean-sightings`, which stays `in_release: false` until the Scripps
Whale Acoustics Lab signs off.

The `cruise_key` integrity ratchet records that dataset's baseline, 66 effort segments with no
`cruise_key` (the cruise labels CC2023-03 and CC2024-07 resolve no reference cruise, sightings Q14;
one segment is misdated, Q07), reached only in that preview.

## IFCB phytoplankton from the CalCOFI CTD (2022-2026)

`sccoos_ifcb-ctd` is staged but held out of this release (`in_release: false`) until the provider confirms the license and citation (Q01, Q02); none of its rows is in the release yet. It holds 671 Imaging FlowCytobot samples (Surface and DCM bottles) from 10 cruises,
Aug 2022 - Jul 2026, summarized by Vivian (Lin) Hou. 103 taxa (102 keyed to WoRMS, plus
"unidentified cells", 37% of all images, as a dataset-local class; the provider's Hemiaulus is summed into Eucampia). `obs` carries `ifcb_abundance`
(images per ml) and `ifcb_biovolume` (um3 per ml) per sample and taxon (37,468 rows); `obs_attribute`
carries the four ESD size classes (29,658 rows); `sample_measurement` carries `ifcb_volume_analyzed`.
Four measurement types are registered. License CC0-1.0 and DOI 10.6075/J05Q4WFB come from the CalOOS
dataset sheet and are awaiting the provider's confirmation for the summary table (Q01).

## Kahru's satellite areas 2–6 are a region layer

A new boundary layer, **Kahru Satellite Areas** (`kahru_satellite_areas`, group *Satellite Regions*),
holds the areas Mati Kahru (SIO) averages satellite chlorophyll over (Kahru et al. 2012, *Deep-Sea
Research II*), for the State of the California Current report: north of line 80, area 3 is the coastal
band 0–100 km from shore and area 2 the transition, 100–300 km; south of it area 6 is coastal, 5 the
transition and 4 offshore. Area 1 (offshore, north) holds too few stations and is left out. Kahru's
station lists (via Rasmus Swalethorp, 2026-10-27) are `metadata/spatial/kahru_areas_stations.csv`, and
each area is the union of the `calcofi4r::cc_grid` cells of its stations, built by
`ingest_spatial.qmd` (`libs/kahru_areas.R`), so the five areas are rows of `spatial` and every sample
inside one has a `sample_spatial` membership.

Version 1 keeps **whole cells**: a line-80 cell is in the one area Kahru listed it in, and the cells
on the 100 km and 300 km borders are not halved, as Rasmus would like them to be when averaging. The
nine SCCOOS inshore stations are not on Kahru's lists, so their cells along the Southern California
coast are in no area.

In the Explorer the layer is in the Regions picker (`lens=region&layer=Kahru Satellite Areas`), and
the Area filter keeps one area: `area=in:Kahru Satellite Areas|Kahru area 5 (transition, south of
line 80)` (URL-encoded; the layer and region names are those of `spatial`).

# v2026.10.30

## The July 2009 bottle casts join their cruise

Every release through v2026.10.21 kept the 100 bottle casts and 230 picoplankton samples of the
July 2009 cruise on a cruise of their own, `2009-07-31M4` (MCARTHUR), while SWFSC and the ichthyo,
CTD, zooscan, PIC and Farallon datasets have the same dates, 2009-07-15 to 2009-08-03, as
`2009-07-33MH` (MCARTHUR II). A join on `cruise_key` found nothing for them, and none got a
`station_uuid`. The bottle database's Cast file names the ship MCARTHUR (31M4, Cruise_ID
`2009-07-14-C-31M4`) for that cruise, and picoplankton's `studyName` carries the same id, although
the McArthur's last CalCOFI cruise was in October 2002. DIC's EXPOCODE `31M420090714` has the same
error, which is why its 51 samples from that cruise had no `cruise_key` at all. A ship rename by name
and code would also move 198502, a real McArthur cruise, so the new
`metadata/cruise_ship_corrections.csv` corrects 31M4 to 33MH for cruise 200907 only, in all three
ingests (`correct_cruise_ship()`, calcofi4db 4.31.0).
The derived `2009-07-31M4` row leaves `cruise`. The providers are asked to confirm (bottle Q19,
picoplankton Q09).

`check_cruise_key_integrity()` passed this in every release because each check looks at one key:
the derived row satisfied the foreign key, 31M4 is MCARTHUR's own code, a derived cruise's span is
its own events', and the overlap check compares cruises of one ship. Its new check 11 stops a
release with any event on a derived cruise at a station that an ichthyo site occupied within 24 h
on a different cruise. On v2026.10.21 it finds exactly these 315 samples and nothing else.

## The CTD team answered two of the zero-rule questions

CTD question Q48 (`est_nitrate_cruise_corr` is 0 on every row of 2301, 2304, 2307 and 2411) is
answered: the CTD team asks that the values stay as published until those DECODR-era cruises are
reprocessed with Kraken, which will replace them. Q49 (the contaminated July baseline of
`est_chlorophyll_a_cruise_corr`) stays open; it is on the team's cruise processing issues log, and
`est_chlorophyll_a_sta_corr` is the series to use for anomalies meanwhile. No data change.

## Every live dataset carries a standing consent question

Each of the 20 released datasets now has one question asking its PI whether CalCOFI.io may publish
it as shown, under its licence (`related_field = consent`), so a PI's yes is recorded where the
provider Sheets already sync, with who, when and the email it came in. Ten are answered: seven are
openly licensed at their public source and three have a yes by email (Rasmus Swalethorp for the
bottle- and CTD-derived products, CDFW for the Dungeness crab megalopae). Nine are open and go to
their PIs through Betty Huang and Erin Satterthwaite; the PIC net-tow dataset waits until Linsey Sala
is ready. The provider Sheets were also brought up to date with answers recorded since September. No
data change.

## A provider Sheet that is behind git can no longer undo a recorded answer

Both Sheet syncs had a blind spot: a pull took every cell that differed from git as an edit, so a
Sheet nobody had refreshed would have put old values back. On 2026-10-22 the question tabs would
have reverted the eDNA, CUFES and ichthyo answers to open, and the metadata tabs would have blanked
102 fields and restored Farallon's licence from CC-BY-4.0 to custom. Now a pull never blanks a value
git holds, never moves a question's status back, flags a different answer on a question git already
closed as a conflict rather than applying it, and treats a metadata value the sidecar held at an
earlier commit as the Sheet being behind, not an edit. A push, which rewrites whole tabs, refuses
while a tab holds an edit nobody has pulled. The one real edit waiting was the team's own triage of
ten holdings, now in `datasets.json` (`status.priority` PR or IP for ten, `status.owner` betty for
seven); every Sheet was then pushed in step with git. No data change.

# v2026.10.21

## The October 2022 eDNA survey moves to its corrected v1.3, and every CTD source archive is kept

This release fixes v2026.10.20's two metadata defects, takes the provider's corrected eDNA archive
and closes the gap that let calcofi.org's 1995-98 CTD files disappear with no copy kept. The
sections below give each change; the bottle, ichthyoplankton, zooplankton and other datasets carry
the same rows as v2026.10.20. Cite this release, not v2026.10.20, for the measurement categories and
faces.

## eDNA: archive v1.3, the ASVs assigned to taxa, and the provider's answers

`calcofi_2022-edna` now reads `dwca-calcofi_october2022_edna-v1.3.zip` (IPT, published 2026-10-19),
in which Garret O'Donnell corrected the "Total number of OTUs or ASVs assigned to taxa": through v1.2
it was a summed read count, so it was held back (question Q04). It is published as two new types,
`edna_asvs_dloop` and `edna_asvs_12s`: the distinct sequences over a filter's libraries of each assay,
not the sum of the per-library values, because PCR replicates share sequences. A filter with one
library of an assay carries exactly the provider's number, which the ingest asserts. The occurrence
and DNA tables are unchanged from v1.2. The citation names Version 1.3; the dataset links the
bioinformatics scripts (github.com/CalCOFI/eDNA_patch) beside the paper. Questions Q04, Q06, Q07,
Q08 and Q10 are answered: the archive carries detections only, because edna2obis drops blanks and
filters with no detection, and it stays that way, as the provider publishes it.

## Every CTD archive the ingest reads is kept on GCS, and a failed download stops the render

calcofi.org listed FinalQC zips for nine cruises that returned 404, and the CTD ingest only warned;
v2026.10.20 recovered eight of them from our archived FinalDB copies. Two gaps let that happen. On
the Mac mini, where releases are cut, the downloads folder is not synced back to GCS, so a zip fetched
from calcofi.org existed on one machine. And a failed download was a `warning()`, which a rendered
notebook hides. Now `calcofi4db::archive_sources()` (4.29.0) keeps each archive the ingest reads,
once by content, at `gs://calcofi-files-public/archive/sources/calcofi/ctd-cast/{md5}/{file}`; a
corrected file re-published under the same name lands beside the old one. `metadata.json`
`sources[]` names each archive's `md5`, calcofi.org `url` and `archive` copy, so the sidecars record
which bytes a release read. Every failed download is listed in the render, and one that leaves its
cruise with no final or preliminary archive stops it unless a provider question names it.

The rebuild was diffed against v2026.10.20 before release (`diff_stage_vs_release()`): the headline
`obs` rows are identical, and `obs_ctd_full` differs by five values, the station-corrected nitrate
and four oxygen estimates of a single upcast scan (cast `0604_014u`, cruise 2006-04-32NM, 403 m),
which the rebuild no longer emits; no value or quality flag changed anywhere else. Its `obs_id`
sequence shifts by those five rows, which is why 22 cruise partitions have new signatures with the
same content. Why that one scan dropped is not yet known. The ingest recorded 295 source archives;
two of them, the raw-cast zips of 2208BH and 1203NH, are 196-byte error pages saved in October 2025
in place of the archive (the ingest does not read raw-cast zips, so no data are affected).

## Farallon's seabird data are CC BY 4.0, the PIC dataset links its collection, and eight questions are filed

`farallon_bird-mammal` was recorded under `custom` terms, pointing at the Farallon Institute's Data
Sharing Agreement (23 July 2025); the agreement releases the data under CC BY 4.0, so the licence
is now `CC-BY-4.0`, and the dataset carries the agreement's requested attribution statement as its
`acknowledgement`.


`sio_pic-zooplankton` names the Pelagic Invertebrate Collection's page as its data source, as
promised with the front-door review. Its question Q07 (preservative and net side) is answered by
Linsey Sala's Parent Net Event table and the net crosswalk (workflows#198). New questions: the
MOCNESS mouth area for gear M2 (Ed Weber, `swfsc_ichthyo`), cruise 1501NH's dual processing and reused
cast numbers (CTD team, `calcofi_ctd-cast`, workflows#134), and bottle cast 24415 of cruise
1986-03-32NM, whose position falls on land near Paso Robles (`calcofi_bottle`, a likely 1° longitude
typo; the position is published as given). Four more came out of measuring the bottle provider's
zero rule and the TEOS-10 sigma-theta: `est_nitrate_cruise_corr` is 0 on every row of cruises 2301,
2304, 2307 and 2411, which looks like a placeholder and gives anomalies of -4 to -12 µmol/L
(`calcofi_ctd-cast` Q48); the July baseline of `est_chlorophyll_a_cruise_corr` is dominated by
values above 20 µg/L from 2000-10 and 2001-07 (Q49); bottle nitrate's code 4 on 277 zeros of
2015-01 (`calcofi_bottle` Q16); and two surface salinities on 2020-07-33P4 (Q17). All four series
are published as given until the provider answers.

## The sixteen METS keys get their category back

v2026.10.20 shipped 16 `calcofi_mets` keys with a NULL category (its known issue). The ingest rebuilds
the `measurement_type` rows it owns and carried only the bounds and `derivation` across the rebuild;
it now carries every registry column, so a blank is filled from the registry and a value the
notebook sets still wins, and it stops if an owned row comes out with a blank where it went in with a
value. `metadata/measurement_type.csv` was never committed blank, so the next re-ingest writes it
unchanged. `sst_c`, `sss_psu`, `tsg1_temp_c`, `tsg1_salinity_psu`, `oxygen`, `uws_flow` and
`bottom_depth_m` return to Physical Oceanography, `par_surf` to Productivity & Pigments and `sw_ph`
to Carbonate System.

## TEOS-10 sigma-theta has a face of its own, and the face registries are checked at release

`sigma_theta_teos10` was registered as a stand-in for `sigma_theta`'s face while carrying its own
NERC P01 (SIGTPR03). A stand-in borrows the lender's chain, so calcofi.io's face check refused it at
the v2026.10.20 deploy, and the key has no face on calcofi.io until the next release. It now takes
`scale`, like `sigma_theta`. `release_database.qmd` runs `validate_measurement_faces()` with the
measurement type registry before it builds `measurements.json` and stops on any finding, including
the new `standsin_own_p01` rule (calcofi4db 4.28.1).

# v2026.10.20

## SWFSC's 14 October export: squid eggs are *Abraliopsis felis*, FROSTI's cruises key by 18DN, and each net carries its side and tow number

Ed Weber's 2026-10-14 export of the SWFSC CalCOFI database answers the ten questions of
2026-10-06 (`metadata/swfsc/ichthyo/questions.csv` Q14, Q17–Q25; `metadata/swfsc/cufes/questions.csv`
Q09–Q15). `swfsc_ichthyo` and `swfsc_cufes` are re-ingested from it; no column was added or removed
in any of its 17 tables. The sections below are what a consumer sees change.

## CUFES "squid eggs" are *Abraliopsis felis*, not market squid

"Bill says we can safely call these Abraliopsis felis, sppcode 9561, AphiaID 341849, because they
are the only squid in this region that have pelagic eggs" (Ed Weber, 2026-10-14; `swfsc_cufes` Q11,
the opposite of what we had proposed). `metadata/measurement_taxon.csv` keys `squid_eggs` and
`squid_eggs_per_m3` to *Abraliopsis felis* (`worms:341849`, ITIS 82401); through v2026.10.19 they
were keyed to *Doryteuthis opalescens* (`worms:574540`).

**Consumers:** every `obs_bio` row of `swfsc_cufes` with `measurement_type` `squid_eggs` /
`squid_eggs_per_m3` (82,334 rows: 41,167 counts and 41,167 concentrations, 18,131 of each with eggs)
changes `taxon_key` from `worms:574540` to `worms:341849`; the
species face and the Explorer label change from "Market squid" to *Abraliopsis felis*. A query
keyed on `worms:574540` finds no CUFES rows in this release.

## FROSTI's seven cruises key by NODC 18DN, not OIFS

SWFSC corrected the ship table: "I dug into the NODC codes for Frosti (yes, 18DN) and Bold Horizon
today and now have a complete and correct table. Also NODC and ICES codes now correspond
completely" (Ed Weber, 2026-10-14; `swfsc_ichthyo` Q14). `create_cruise_key()` mints `YYYY-MM-NODC`
from `ship.ship_nodc`, so the seven FROSTI cruises change key (Ben Best, 2026-10-20, decision D1:
adopt the corrected code; NODC's own platform list says 18DN). Every dataset that keys events to
them (`swfsc_ichthyo`, `swfsc_cufes`, `cdfw_dungeness-crab`, `sio_pic-zooplankton`,
`cce-lter_euphausiids`, `cce-lter_zoodb`; 4,999 `sample` rows in v2026.10.19) is re-rendered against
the new `cruise` shard, and `ship_ices` now equals `ship_nodc` for every ship.

**Consumers:** the old keys are gone from `cruise`, `sample`, `obs_bio`, `obs_env` and
`climatology`; map them one to one:

| v2026.10.19 | now |
|---|---|
| `2003-07-OIFS` | `2003-07-18DN` |
| `2004-03-OIFS` | `2004-03-18DN` |
| `2004-07-OIFS` | `2004-07-18DN` |
| `2005-03-OIFS` | `2005-03-18DN` |
| `2009-04-OIFS` | `2009-04-18DN` |
| `2010-04-OIFS` | `2010-04-18DN` |
| `2011-04-OIFS` | `2011-04-18DN` |

`cruise.cruise_uuid` is unchanged for all seven, so a join on SWFSC's CruiseId needs no mapping.
Measured against v2026.10.19 on the re-ingested shards: 2,750 `swfsc_cufes` and 2,047 `swfsc_ichthyo`
`sample` rows change key (one fewer than the 2,048 of v2026.10.19: a removed net-less tow was on
2011-04); the other four datasets re-key at the release run.

## One ichthyo species code re-keys: 844 "Microdesmidae" is `worms:151793`

SWFSC's rebuilt Species table re-points code 844 (*Microdesmidae*) from AphiaID 151423 (family
Microdesmidae) to 151793 (subfamily Microdesminae, WoRMS's accepted placement). The ingest keys what
the source supplies, so its 6 `obs_bio` rows (8 larvae) move from `taxon_key` `worms:151423` to
`worms:151793`; SWFSC's verbatim name stays on `dataset_taxon`. Every other ichthyo `abundance` value
is identical to v2026.10.19 (487,610 of 487,616 rows pair exactly), and `data/flagged/species_worms_lookup_check.csv`
is empty: every code now keys its own source AphiaID and every `SpeciesWormsLookup` name agrees with
WoRMS (11 rows at v2026.10.19).

**Consumers:** `worms:151423` has no ichthyo rows in this release; read `worms:151793`.

## Each ichthyoplankton net carries its side and tow number: `ichthyo_net`

The core projection drops two source columns: `Net.NetSide` (starboard or port of a bongo pair) and
`Tow.TowNumber` (which of several tows of one type at one station occupation). They are what tells
the two nets of a CalBOBL or PairoVET tow, and two tows of one type at one occupation, apart, and the
SIO Pelagic Invertebrate Collection's "Parent Net Event" table is matched to the released nets on
exactly those (Linsey Sala; Ben Best, 2026-10-20, decision D2). New table **`ichthyo_net`**, one row
per net (77,888): `sample_key` (the net's; primary key and FK to `sample`), `net_uuid` (SWFSC's
NetId, = `sample.source_uuid`), `tow_uuid` (SWFSC's TowId), `net_side` (`S` on 56,248 nets, `P` on
3,557, NULL on the 18,083 single-net C1, CalVET and Manta nets), `tow_number` (1 on all but 121 tows;
up to 2 on C1, 3 on CalBOBL, 6 on Manta and 50 on PairoVET; (station, tow type, tow number) is unique)
and `tow_type`. Declared in `core_relationships()` (calcofi4db 4.28.0), beside `fish`. Every two-net
tow is one S and one P. `fish` itself is unchanged (10,796 rows identical to v2026.10.19).

## The cruise reference is the union of SWFSC's dbo and stg schemas

"You now have the union of my stg and dbo cruises" (Ed Weber, 2026-10-14; `swfsc_ichthyo` Q23).
`Cruise.csv` goes 694 → 739 rows, 50 of them with no station: the two cruises whose ichthyoplankton
are back in staging (198202JD, 198212JD — the ingest now asserts they have no Station, Tow or Net
row rather than no Cruise row), CUFES-only cruises, and cruises only the bottle and CTD sources
sample. Consequences in `cruise`:

- 21 keys that v2026.10.19 completed as `cruise_key_method = 'derived'` rows (1952-09 BD, 1989-08
  NH, and 19 bottle/CTD cruises from 2016-11 to 2025-07) are now `swfsc` rows with a `cruise_uuid`;
  `derived` falls from 151 to 130, mostly 1949–1959 cruises.
- A reference row with no station has no tow span, and the 21 above would have lost the span their
  derived row carried. `complete_cruise_reference()` (calcofi4db 4.28.0) now fills a NULL span from
  the events the other datasets key to the cruise, before adding any derived row, so check 6 of
  `check_cruise_key_integrity()` (an event within its cruise's span) keeps covering them. A row with
  its own tow span keeps it; a row no dataset keys to stays NULL.
- The 40 `cce-lter_euphausiids` tows of February 1982 key `1982-02-31JD` again (they resolved no
  cruise in v2026.10.05–v2026.10.19); the release's NULL-`cruise_key` ratchet for that dataset
  returns to 420.
- 24 brand-new SWFSC keys with no event in any dataset (e.g. `1993-09-31M4` beside `1993-09-31JD`,
  and the Lasker's 2019-07, 2021-03, 2021-07, 2022-07).

## Nine net-less tows and the egg stages 12–15 are gone at source; two proportions sorted corrected

- `Tow` 74,394 → 74,385: the nine CalBOBL tows with no Net row "were all spoiled samples, spilled
  samples, or lost vials. They are now removed" (`swfsc_ichthyo` Q21). They carried no observation
  and no effort, so `sample` loses nine tow rows (1978-08 VA, 1982-03 PN, 1985-05 JD ×2, 1999-08 NH,
  2007-04 JD, 2011-04 FR, 2012-03 SH, 2021-01 RL) and nothing else; true-zero tows go 6,302 → 6,293.
  Three of them were their station's only tow, so three `site` rows (1978-08-57VA 136.7 023.0,
  1982-03-90PN 093.3 035.0, 2021-01-33UD 080.0 060.0) now have no tow and a NULL `datetime`, as the
  stations of the 15 tow-less cruises already did.
- `EggStage` 18,914 → 18,245: every stage 12–15 row is removed at source — anchovy and sardine stage
  12 was "a lazy, stupid hack that they did to flag some records for DEPM", and the Dover and Rex
  sole rows go with them (Q22). The ingest already screened them out, so the published `stage`
  distribution is unchanged; the screen is now a guard that expects zero rows.
- Two C1 nets' `PropSorted` 3.4 → 0.294 and 4.286 → 0.233, and their `SmallPlankton` 10 → 34 and
  7 → 30 ml (Q21): `sample_measurement` `prop_sorted` and `small_plankton_biomass` change on those
  two nets and nowhere else (every other `sample_measurement` value of the dataset is identical). The
  five "empty bongo tows with no zooplankton volume" are port-net-only tows, and a port net carries
  no zooplankton volume by design ("I don't have any non-port bongo tows in the db without
  zooplankton volumes"); the ingest now counts a missing volume on non-port nets only (0).
- `Cufes` 202101 RL sample 100: `StopPumpSpeed` 40.0 → 0.64 (`swfsc_cufes` Q10), so that sample's
  `pump_speed_mean` and `volume_pumped_m3` change and its one non-zero `egg_concentration` (squid)
  goes 0.00113 → 0.0360 eggs/m³ (×31.75); its five other counts are zero. That is the only CUFES
  value that changes: all 550,162 `obs_bio` rows pair with v2026.10.19 once the squid key is mapped.

## NetDepth is the estimated depth with all wire out, and the stations where it is below the sea floor go back to SWFSC

"It is the estimated depth when all wire is out. It is roughly the maximum depth of the tow but
that estimate might be a little off. The 'possible' sounds too certain here" (Ed Weber, 2026-10-14;
`swfsc_ichthyo` Q19). Every description that said "maximum possible depth" now says this; the data
(`sample.depth_max_m` on tows and nets) and the release's own ratchet (210 stations more than 10 m
below the deepest GEBCO cell around them) are unchanged, because `Net.NetDepth` is unchanged in the
export. Those 210 stations, with their tow and net UUIDs, are in
`data/flagged/netdepth_below_seafloor.csv` for SWFSC to screen ("If you send me the problems we can
also try to screen some of these for errors").

## `fish` is fish larger than larval size, counted in addition to the larvae

"They are fish larger than larvae size. So generally juveniles but not exclusively. They are not in
both tables" (Ed Weber, 2026-10-14; `swfsc_ichthyo` Q20). The table stays (Ben Best, 2026-10-20,
decision D3) and is described so: additive to the larval abundance of the same net and species code,
never double-counted, and still not projected into `obs` because no life stage in the vocabulary says
exactly "larger than larval size". The 974 orphan `LarvaeMeasured` rows and the 629 lost larval-stage
records are "expected. Some of these may be reconstructed from paper sheets" (Q17, Q18): still
flagged, still unreleased.

## Other answers recorded

- CUFES "is ongoing. We cannot keep up with processing given our current staffing right now" (Q13);
  the record still ends 2022-04-27. The 37 CUFES samples with a start but no stop position are kept
  at their start position until SWFSC confirms whether "Yes to removing recs with no stop position"
  means them (Q14, proposed; decision D5).
- The five cruises with no station at v2026.10.05 "all have CUFES data … At least the last two have
  unprocessed staged tow data that will eventually be uploaded" (Q24).
- SWFSC rebuilt its ITIS and WoRMS lookups; `taxon.scientific_name` stays the WoRMS accepted name
  and `dataset_taxon.ds_scientific_name` SWFSC's verbatim name, as provenance (Q25; decision D4). Any
  code still keyed to another id than its source AphiaID is listed in
  `data/flagged/species_worms_lookup_check.csv` for SWFSC, never patched by an override.
- `swfsc_ichthyo` gains `link_data_source` (NOAA InPort item 20691, the provider's record of the
  database), so calcofi.io shows an "Original at" link for it.

## A new dataset: `calcofi_bottle-derived`, spice and TEOS-10 sigma-theta at every bottle since 1949

Rasmus Swalethorp asked for values derived from the bottle database to live in a dataset of their own,
back-calculated to the start of the record (thread "calcofi derived data", 2026-10-19), after
Nastassia Patin asked for spice at each bottle depth. `ingest_calcofi_bottle-derived.qmd` computes two
values per bottle from the bottle's own temperature and salinity, at the sea pressure of its depth
(`gsw_p_from_z(-depth, latitude)`):

- **`spiciness0`** (kg m⁻³), the same key and the same rule (`ctd_spice()`) as the CTD derived
  products. Filter on `dataset_key` to keep the bottle and CTD series apart. The registry row now lists
  both datasets in `_source_datasets` (Ben Best, decision D8).
- **`sigma_theta_teos10`** (kg m⁻³), new: potential density anomaly at 0 dbar by TEOS-10
  (`gsw_sigma0`), NERC P01 `SIGTPR03`. The bottle database's own `sigma_theta` is DECODR's legacy value
  and stays as it is in `calcofi_bottle`. The new key does not join its `variable`, because both come
  from the same bottles.

Flags come first: a bottle whose `T_qual` or `S_qual` is 8 or 9 gets neither value. A cruise whose
input is known to be wrong is withheld by name: all 918 bottles of 2021-05-3322, whose published
salinity equals its own sigma-theta, so the salinity column holds sigma-theta (`calcofi_bottle` Q13,
open with the provider). A value we know is wrong never enters a derived product (Ben Best,
2026-10-20), and the cruise returns when Q13 is answered (Q03). Of 843,828 other bottles with a
temperature and a salinity, 2,155 are flagged, so **841,673 bottles** (1949-02-28 to 2021-02-03) carry
both values, 1,683,346 `obs_env` rows. The dataset emits no `sample`; every row sits on its
`calcofi_bottle` bottle. `build_climatology()` takes every `obs_env` row, so both types get baseline
cells under this `dataset_key`. The rule is calcofi4db's new `bottle_spice_sigma0()` (4.27.0), and its
tests compare it to the Gibbs SeaWater functions directly. The declared bound for
`sigma_theta_teos10` is −8 to 37 kg m⁻³: `gsw_sigma0` over the registered bottle temperature and
salinity bounds (Q02). `spiciness0` keeps its −25 to 18 bound.

Over 839,590 bottles that also have an unflagged legacy value, TEOS-10 minus legacy is a median
0.0041 kg m⁻³ in absolute value (p99 0.0150, max 0.786). 10 bottles differ by more than 0.1 and are
listed for the provider (Q03). Licence and PI inherit `calcofi_bottle`'s open questions (Q01).
`ingest_calcofi_ctd-derived.qmd` now merges into `_source_datasets` rather than overwriting it, so
re-rendering it no longer drops the bottle dataset from `spiciness0`.

## CalCOFI 2607's second temperature sensor is judged by the provider's own flags, and a sigma-theta computed from a flagged sensor is flagged

The 24 provisional flags on cruise 2026-07-3322 (casts 1-6, both directions, the secondary temperature
sensor and the 11 series derived from it) are gone. We had set them on 2026-09-24 because the provider's
cruise notes called the sensor faulty on all six casts; the provider's corrected file now carries its own
codes (9 on casts 1U, 5U, 6D, 6U and 385 of the 515 bins of 5D) and Ben Gire wrote that the processed
files are accurate. Casts 2-4 and the downcast of cast 1, which the provider leaves unflagged, therefore
enter the sensor-pair averages again (the secondary reads about 0.15 degC from the primary there). Against
v2026.10.19, from the provider's file: `temperature_ave` changes on 841 one-metre bins (at most 0.257
degC), `salinity_ave_corr` on 889 (0.370), `oxygen_ml_l_ave_cruise_corr` on 889 (0.222 ml/L),
`oxygen_ml_l_ave_sta_corr` on 194 (0.281 ml/L) and `oxygen_umol_kg_ave_sta_corr` on 194 (12.31 umol/kg),
and the derived `spiciness0` on 889 bins (0.269). Of those bins, 151 (temperature), 157 (salinity and
spiciness) and 41 (oxygen, sta_corr) sit at depths published in `obs`. The 12 sensor-2 series change only
in `measurement_qual` on the bins the provider did not flag (9,864 values); no sensor-2 value changes, and
nothing else outside 2607 moves for this change. **Consumers:** a 2607 anomaly or section built on these
averages shifts by up to the amounts above.

Where the provider flags a temperature or salinity 8 or 9 it often leaves the sigma-theta computed from it
unflagged (`SigThetaTS2Q` is blank on 2607 casts 1U, 5D and 6U where `Temp2Q` is 9), and the derived
`sigma_theta_ave` and mixed-layer depths read only the sigma flags. A bad sensor's sigma-theta therefore
entered the average. The ingest now writes the sensor's flag onto its sigma-theta (`sigma_theta_1` from
`temperature_1` and `salinity_1`, `sigma_theta_2` from the second pair; 9 over 8; the provider's own 8/9 is
kept), after the provider's flags and before anything is averaged, and `calcofi_ctd-derived` asserts that no
`sigma_theta_ave` includes a sensor whose sigma, temperature or salinity is flagged. Against v2026.10.19 this
touches 28 cruises and 194 casts, 2607 included, and no sigma value changes: `sigma_theta_1` gains a flag on
4,994 values (419 at depths published in `obs`) and `sigma_theta_2` on 5,788 (not published in `obs`);
`sigma_theta_ave` changes on 10,188 one-metre bins (at most 4.27 kg/m3, in 2005-07-32NM) and disappears on 413
where both sensors are now flagged (825 changed or removed at depths published in `obs`, 24 of them removed);
the per-cast `mld_sigma_theta_002` changes on 24 casts (at most 26.2 m) and `mld_sigma_theta_0125` on 31 (at
most 59.9 m), and each vanishes on 3 casts. The largest effects outside 2607 are 2016-11-33P4, 2012-07-32I1,
2018-02-3322, 2008-01-31JD, 2005-04-32NM, 2001-01-31JD, 2005-07-32NM and 2001-07-32NM. The `climatology`
(1993-2013 baseline) moves on 336 monthly cells of `sigma_theta_ave` (at most 0.251 kg/m3), 221 of
`sigma_theta_1` (0.174), 16 of `mld_sigma_theta_002` (5.95 m) and 23 of `mld_sigma_theta_0125` (6.36 m); no
cell appears or disappears. **Consumers:** `sigma_theta_1` rows with `measurement_qual` 8 or 9 are now more
numerous, so a query that does not apply `cc_qual_ok_sql()` / `qual_ok_sql()` / `qualOkSQL()` sees values it
did not see flagged before, and a `sigma_theta_ave` anomaly on those cruises changes.

The bottle database's `sigma_theta` and `r_dynamic_height` are now described as legacy DECODR values:
computed by the bottle database's old DECODR algorithm, which does not reproduce a Sea-Bird or TEOS-10
computation from the same temperature and salinity (Ben Gire, 2026-10-16). They are kept as published
(Rasmus Swalethorp: "keep legacy, add modern, document"); no value changes. A TEOS-10 recomputation is
planned as a separate dataset.

## Eight CTD cruises from 1995–98 return: 9501JD, 9712SP and 9803SP–9812SP

These cruises had no CTD casts in any earlier release; they return with 368 casts and 320,384 `obs_env`
rows from `calcofi_ctd-cast` (1995-01-31JD 134 casts and 125,232 rows; 1997-12-32QU 18 and 15,975;
1998-03-32QU 32 and 21,352; 1998-05-32QU 38 and 28,329; 1998-08-32QU 38 and 34,877; 1998-10-32QU 38
and 33,764; 1998-11-32QU 38 and 34,591; 1998-12-32QU 32 and 26,264). No other 1995–98 cruise changed
against v2026.10.19. calcofi.org listed a final (`CTDFinalQC`) zip for
each, but every one returned 404, so the ingest skipped it with only a warning, and it also skipped the
cruise's `CTDFinalDB` copy on the Shared Drive (from JRW's pre-1998 archive) as a duplicate of the web
final it never got. By 2026-10-20 calcofi.org lists only the raw zips for these cruises, so the
`CTDFinalDB` copies are read (Ben Best, 2026-10-20). `19-9712SP_CTDFinalDB` writes cast 005d at 521 m
twice, 9 s apart; that one scan is recorded in the duplicate-scan ratchet as new coverage
(`1997-12-32QU` = 1). The ingest now stops when a web final it means to read fails to download while its
Shared Drive copy is skipped, so a cruise cannot vanish this way again. Whether `CTDFinalDB` is the
record for these cruises is ctd-cast Q46, open with the CTD team.

## Known issue: sixteen underway and meteorology keys carry no category

Re-running the `calcofi_mets` ingest for this release blanked the `category` of its own rows in
`metadata/measurement_type.csv`: the notebook rebuilds the rows it owns and carried only the bounds
and `derivation` across the rebuild. So in this release's `measurement_type` table and
`measurements.json`, 16 keys have a NULL category. No value changed. calcofi.io gives such a key its
dataset's category, Meteorology & Sea State, which is right for seven of them; until the next
release, which carries the fix, `sst_c`, `sss_psu`, `tsg1_temp_c`, `tsg1_salinity_psu`, `oxygen`,
`uws_flow` and `bottom_depth_m` show there instead of under Physical Oceanography, `par_surf` instead
of Productivity & Pigments, and `sw_ph` instead of Carbonate System.

# v2026.10.19
## Each measurement key has an authored short title

`measurements.json` gains `short_label` per key (calcofi.io issue #30, decision D13): the name a
measurement page head shows beside its picture, such as "Dissolved oxygen (ml/L)", while `label`
keeps the full name with its method notes. It is authored in a new `short_label` column of
`metadata/measurement_face.csv` and validated by calcofi4db 4.26.0: at most 48 characters, unique
across keys, no trailing punctuation. Until now calcofi.io cut `label` at its first comma or colon.
Keys that would have shared a title are told apart by where they were measured, for example
"Surface PAR (CTD cast)" and "Surface PAR (underway)". `dissolved_iron`, which had no row in the face
registry, now has one (`face_kind` none: dissolved iron is defined by the filter, a mix of Fe(II),
Fe(III) and organically bound iron, so there is no single thing to draw).

## The euphausiid dataset credits Mark D. Ohman as its PI

`cce-lter_euphausiids` listed Rasmus Swalethorp and Linsey Sala as PIs and Mark D. Ohman and Moira
Decima as creators. Mark D. Ohman's correction: PI Mark D. Ohman; creators Mark D. Ohman and Linsey
Sala. The calcofi_bottle description now says what its "Cast" file is (the rosette cast the bottles
came up on), since a reader took it for the CTD Cast Files dataset.

## A `#` inside a registry field is no longer cut off as a comment

The registry readers skipped comments with `readr::read_csv(comment = "#")`, which cuts every line at
its first `#`. The two `measurement_chem.csv` rows for chlorophyll-a's method product (pheophytin a,
on `chlorophyll_a` and `btl_chlorophyll_a`) cite a calcofi.org URL with a text fragment
(`#:~:text=…`), so they lost the fragment and their `note` ("what acid turns it into"). calcofi4db
4.26.0 skips only the leading block of `#` lines, and both rows now read whole.

# v2026.10.14

## BOEM wind leases, oil and gas leases, planning areas and Chumash Heritage are areas you can filter by

Seven boundary layers come from the [Ocean Metrics gazetteer](https://oceanmetrics.io/places/) and
were map layers only: the Explorer listed them in the Area filter but greyed them out, because
`ingest_spatial.qmd` skipped them. They are now in `spatial` and `sample_spatial` like every other
layer. Each one's `places.parquet` is read at a pinned gazetteer version, its sha256 checked
(`calcofi4db::read_gazetteer_layer()`, calcofi4db 4.25.0), and the pins are kept in
`data/parquet/spatial/gazetteer_pins.csv`. All seven are at gazetteer v1.1.0 in this release.

Each layer's regions and root samples (counted in the v2026.10.14 staging build's `sample_spatial`):

| layer | gazetteer collection | regions | with samples | root samples |
|---|---|---|---|---|
| BOEM OCS Planning Areas | `boem_ocs_planning` | 4 | 4 | 293,149 |
| BOEM 11th National OCS Program | `boem_program_11_draft` | 3 | 3 | 286,942 |
| National Marine Sanctuaries | `noaa_sanctuaries` | 7 | 7 | 48,562 |
| BOEM Pacific Oil & Gas Leases | `boem_pacific_og_leases` | 30 | 30 | 1,444 |
| SoCal Aquaculture AOAs | `noaa_aoa_socal` | 10 | 8 | 713 |
| BOEM Wind Leases | `boem_wind_leases` | 5 | 5 | 554 |
| BOEM Wind Planning Areas | `boem_wind_planning_rescinded` | 235 | 33 | 45 |

- **Status travels with each region.** `spatial_attribute` carries the gazetteer's `status`,
  `status_date`, `status_source`, the source's own code `status_upstream` and the dated
  `status_history`. `spatial_layers.json` gains the layer status (`status`, `status_label`,
  `status_history`, `created`, `source_date`, `gazetteer_version`) and, for every layer, `region_status`
  (`name`, `status`, `status_date` of each region that holds samples). So the Explorer can say "BOEM
  Wind Planning Areas (rescinded 2025-07-30)" and "OCS-P 0564 Commercial - Golden State Wind LLC
  (settlement pending 2026-04-27)".
- **The California wind leases have a dated history.** It comes from BOEM's lease documents.
  - OCS-P 0561 (RWE): settlement 2026-08-04, relinquished 2026-09-03.
  - OCS-P 0564 (Golden State Wind): settlement pending since 2026-04-27.
  - OCS-P 0565 (Invenergy): settlement 2026-06-12, cancelled 2026-07-10.
  - OCS-P 0562 and 0563: active.
  
  The geometries are kept whatever the status. A rescinded or cancelled area stays a region you can
  filter by, with its status beside its name.
- **Only features touching the CalCOFI study area join `spatial`.** The study area is the extent of
  the station grid, 135.25°W–105.75°W and 18.4°N–49.25°N. Features are kept whole, never clipped, so
  membership stays exact. The national layers shrink: sanctuaries 47 → 7, wind planning areas
  3,325 → 235 (outlines and OCS blocks), OCS planning areas 27 → 4. Four samples outside the box lose
  a gazetteer region they touched: three 2015 CUFES underway points off SE Alaska and a 2002 ichthyo
  station off Oahu.
- **National Marine Sanctuaries now come from the gazetteer** (NOAA ONMS via MarineCadastre). This adds
  **Chumash Heritage** (designated 2024; explore#34), splits Channel Islands into its Northern and Santa
  Barbara sections, and drops the bad name "Flower Garden BanksUpdated 03/23/21". **Consumers:** the
  region names change from the short form ("Channel Islands", "Monterey Bay") to the full name
  ("Monterey Bay National Marine Sanctuary"). The Explorer widens an old short name to the regions it
  prefixes.
- **SoCal Aquaculture AOAs now come from the gazetteer.** The AOA codes stay the names (CN1-A … N2-E).
  The duplicate registry row `noaa_aoa_socal` is removed; the Explorer maps its slug to
  `noaa_aquaculture_aoas`.
- **BOEM Wind Planning Areas is a different layer from the one v2026.10.08 carried.** That one was
  BOEM's 2023 planning areas, with Humboldt and Morro Bay (793 samples in 3 areas). BOEM's current
  layer holds only the areas never leased, all rescinded on 2025-07-30. The California WEAs became
  leases OCS-P 0561–0565, so they are in BOEM Wind Leases.
- **The Pacific oil and gas leases drop four renewable leases.** BOEM's Pacific cadastral service lists
  OCS-P 0560 and 0562–0564 as `RENACV`. 0562–0564 are wind leases, in BOEM Wind Leases with their dated
  status.
- **`spatial.geojson` keeps only the gazetteer regions that hold samples**, so the national layers do
  not bloat the sidecar. The Explorer draws the full layers from the gazetteer's PMTiles.

## CTD quality code 4 means "below detection limit"

The provider defined CTD code 4 (Ben Gire, 2026-10-13): **below detection limit**, reported as 0. On the
corrected chlorophyll-a and nitrate estimates only a negative value is set to 0 and coded 4; the code
may be used on any CTD sensor series. `metadata/measurement_qual.csv` renames the code from
`set_to_zero` to `below_detection` and says so. No value changes: the zeros still count in averages,
integrated chlorophyll and anomalies. Cruises after 2107 are to be reprocessed with the same rule;
earlier cruises, the 1993–2013 baseline included, keep their negatives or gaps for now.

# v2026.10.13

## CalCOFI 2607 (2026-07-3322): the corrected preliminary CTD files

The CTD team re-published `20-2607SH_CTDPrelim.zip` on calcofi.org on 2026-10-12 (Ben Gire). The
Shared Drive copy the pipeline reads was replaced with it the next day. The bins and columns are the
same as before. Diffed per measurement type against the shards v2026.10.08 was cut from, **nothing
outside 2607 changed** (0 of 4,931 `obs` and 0 of 6,093 `obs_ctd_full` cruise × type cells). In 2607:

- **A new CTD quality code, 4**: a corrected chlorophyll-a or nitrate estimate that came out negative
  is now 0 instead of blank. It is registered in `metadata/measurement_qual.csv` as `set_to_zero`, and
  `qual_ok` keeps it: the zero is a real value and counts in averages, integrated chlorophyll and
  anomalies. This fills about 1,000–2,900 bins per estimate (`est_chlorophyll_a_*`,
  `est_nitrate_*`).
- **The nitrate and chlorophyll estimates were recalibrated by the provider**: nitrate by up to
  1.0 µM (`est_nitrate_sta_corr`), chlorophyll by up to 0.003 µg/L.
- **Sensor-2 oxygen** (`oxygen_umol_kg_2_*`) was recalibrated (up to 1.06 µmol/kg), and 2,213 of its
  values were blanked and flagged 9 on the early casts. **The averaged oxygen and temperature are
  unchanged**: the pipeline already used sensor 1 alone on casts 1–6 (`flag_overrides.csv`, from the
  provider's cruise note that the secondary temperature sensor was faulty; question Q37), and
  rebuilds every pair with `combine_sensor_pair_sql()`.
- **`btl_temperature` is new for 2607** (2,396 bins: the provider filled the file's `BTL_Temp`
  column). Two bottles' nutrients moved out of their 1 m bins.
- **Derived products:** `chl_integrated` changed on 72 casts (mean +0.01 mg/m², at most +0.75), and
  `chl_integrated_depth` deepened on 54 casts (mean +5 m, at most +132 m), because the zeros now count
  as good bins instead of ending the integral. The mixed-layer depths, `chl_max_depth`, `spiciness0`
  and `sigma_theta_ave` are unchanged.

## Anomalies for the derived CTD products, and a seasonal baseline

Rasmus Swalethorp asked for both (2026-10-06, 2026-10-07). The `climatology` table (calcofi4db
4.24.0) now carries:

- **Per-cast baselines** for the derived products in `sample_measurement`: the three mixed-layer
  depths (`mld_sigma_theta_002`, `mld_sigma_theta_0125`, `mld_temperature_02`), `chl_max_depth`,
  `chl_max` and `chl_integrated`. They use the same rules (station, cruise month, 1993–2013, at least
  5 cruises). Such a value has no depth, so its row's **`depth_bin` is NULL**. `relationships.json`
  declares that column as `nullable_key_columns`.
- **A seasonal baseline beside the monthly one**: new columns `quarter`, `season_mean`, `season_sd`,
  `season_n`, `season_n_cruises`, by the quarter of the cruise's month (Q1 Jan–Mar … Q4 Oct–Dec).
  They are set on every month of a quarter that has at least 5 cruises. Where only the season passes
  (mostly the northern lines 60–73.3), the row has a seasonal mean and a **NULL `clim_mean`**.

**`obs_env` / `obs_bio` `year` and `quarter` are the cruise's**, not the cast's calendar date. 2607's
inshore 93.3 casts were worked on 30 June and now fall in Q3 with the rest of the July cruise, the
same season their baseline is filed under.

**Consumers:** a row that exists is no longer always a monthly baseline. Test `clim_mean IS NOT NULL`
before subtracting. A per-bin join on `depth_bin = <n>` never matches a per-cast cell. Columns were
appended, never renamed.

## The US EEZ, territorial sea and contiguous zone are areas you can filter by

`sample_spatial` had no memberships for the three US maritime zones, because the NOAA limits they
were drawn from are lines (workflows#169). They are now polygons of the Pacific coast from the Marine
Regions Maritime Boundaries Geodatabase (Flanders Marine Institute; EEZ v12, 12 NM and 24 NM v4;
CC BY 4.0), so the Explorer's Area filter and Regions lens can use them. The layer ids and names are
unchanged: `200NM EEZ` (0–200 NM), `12NM Territorial Sea` (0–12 NM) and `24NM Contiguous Zone`, the
band from 12 to 24 NM. All three are named `Pacific Coast`.

BOEM's 2023 Wind Planning Areas, which BOEM rescinded on 30 July 2025, are no longer an area layer:
`spatial` and `sample_spatial` drop `BOEM Wind Planning Areas` (in v2026.10.08, 793 samples in 3
areas). The Explorer draws BOEM's current wind leases, the rescinded planning areas and three other BOEM
layers from the Ocean Metrics gazetteer instead; those are map layers only, not areas you can filter
samples by.

## Seabird and marine mammal surveys of July 2021 and August 2022 now have their cruise

`farallon_bird-mammal` matches each survey to the CalCOFI cruise its observers rode by the stations
occupied the same day. The track was the ichthyoplankton tows alone, so the two surveys on cruises
without a tow, `CAC2021_7` (`2021-07-33P4`) and `CAC2022_8` (`2022-08-39C2`), had a NULL
`cruise_key` (workflows#74). The track now includes the CTD casts. `Fronts_0711`, a CCE-LTER process
cruise with no CalCOFI cruise, stays NULL. `CAC2021_7`'s 466 transects carry no observations in the
source (question Q11, also open for January 2021 and October 2022), so 2021-07-33P4 is a third
farallon cruise with effort and no sightings.

# v2026.10.08

## The three marine mammal datasets are withdrawn until the lab that collected them has reviewed them

`sio_cetacean-sightings`, `sio_cetacean-sonobuoy` and `sio_cetacean-edna` entered in v2026.10.05 from
CalCOFI/marmam-app, the copy a Shiny app was built on, with their licences and citations still being
asked of the provider. We published before the Scripps Whale Acoustics Lab had reviewed them. Simone
Baumann-Pickering (2026-10-07) explained that the app's data were exploratory, not the lab's final
QA/QC'd product, that the lab had meant to hold marine mammal data until Michaela Alksne's density
manuscript is submitted, and that the eDNA screens were generated by the Semmens team. All three are
now `in_release: false`, so none of their rows is in this release:

- **`sio_cetacean-sightings`** is being re-ingested from the QA/QC'd on-effort sightings and segments
  Michaela Alksne prepared, and returns only when the lab signs off on it, its licence and its
  citation.
- **`sio_cetacean-sonobuoy`** waits until the lab identifies the product to distribute publicly.
- **`sio_cetacean-edna`** waits on the Semmens team.

Their ingest notebooks are also off calcofi.io/workflows. The `sample_type` values (`sighting`,
`deployment`, `scan`, `water`) and the `measurement_type` rows they introduced stay in the registry
with no rows behind them; `edna_presence` is still filled by `calcofi_2022-edna`.

**v2026.10.05 and v2026.10.06 are retired.** They carried the marmam-app rows, so their parquet is
removed (`scripts/thin_releases.R --withdraw`); nothing in them was rewritten. Their catalogs,
sidecars, release notes and DOIs stay, and each `retired.json` names this release as the one to read
instead.

**Consumers:** a query filtered on `dataset_key LIKE 'sio_cetacean%'` now returns no rows.

# v2026.10.06

## The climatology is filed by the cruise's month, so a cruise that began in June has a July baseline

`climatology` grouped each observation by the calendar month it was taken, and every consumer
matched an anomaly the same way. A cruise sails for two to three weeks and often begins in the last
days of the month before its own: CalCOFI 2607 (`2026-07-3322`) worked line 93.3 from station 26.4
to 45 on 30 June and from 50 outward on 1–2 July, so ctd-transects drew no anomaly inshore of
station 50 ("no baseline for this month"), although 12–14 July cruises of 1993–2013 had sampled
each of those stations (Rasmus Swalethorp, 2026-10-06). The baseline itself was split the same way:
within 1993–2013, 9.9 % of CTD casts (35 cruises) and 9.3 % of bottle samples are dated in another
month than their cruise's (whole cruises designated April were worked mostly in March, and
1999-08-32NM has three samples dated January). Those values were missing from their own season's
baseline and stranded in a month few cruises sample, where most failed the five-cruise floor.

Now the month is the one `cruise_key` designates (`YYYY-MM-NODC`), and the window is tested on
the cruise's year; the event date is used only when the key does not parse
(`calcofi4db::build_climatology()` 4.22.0). Measured on v2026.10.05's `obs_env` for CTD
`temperature_ave`: 21,757 cells become 21,686 (1,385 gained, 1,456 lost, mostly March cells that
held the early days of April cruises); a third of the 20,301 shared cells gain cruises, and their
means move by 0.057 °C on average and by up to 1.75 °C. The share of post-2013 CTD temperature
values with a baseline rises from 83.6 % to 85.8 % (station-corrected chlorophyll 83.8 % → 85.5 %).

**Consumers:** match an anomaly on `substr(cruise_key, 6, 2)`, not `month(datetime)`.
ctd-transects, the Explorer's Sections lens, `calcofi4r::cc_anomaly()` (1.26.0) and the measurement
pages' anomaly series (`build_measurements_catalog()`) do.

# v2026.10.05

## The grid is one cell per official station, and a key no longer names the same water

`grid` was 218 Voronoi cells of an idealized lattice (5, 10 and 20 station units in `+proj=calcofi`),
clipped by a coarse coastline and patched by hand: 48 sites lay more than 1 km off their line, 19
cells were in several pieces, and 13 cells held two to four of the official stations, which is
why the climatology moved to `site_key` in v2026.09 (CalCOFI/workflows#130, #86,
CalCOFI/db-viz-station#19). It is now **one cell per official station, beside the previous cells
it keeps**: 225 cells.

- **113 station cells**: the Voronoi tessellation of the official station positions
  (<https://calcofi.org/sampling-info/station-positions/>, the nine SCCOOS inshore stations
  included), confined to the 106 previous cells it replaces, so an outer station's cell stops
  where the previous grid stopped it (line 95.0 in the south, 20 nautical miles beyond line
  93.3). Every official station is the site of its own cell (`grid.geom_ctr`, on its line by
  construction) and no cell holds two.
- **112 kept cells**: the previous cells whose label lies more than 20 nautical miles outside the
  official pattern, with their own boundaries, pieces and keys. No `sample` row whose previous
  cell is kept changes key (0 of 455,930), and historical line 96.7 stays in the line-100 cells.
- Both end at the OpenStreetMap coastline (islets under 1 km² dropped, pulled back 300 m,
  simplified to 100 m) instead of Natural Earth's. The table's columns are unchanged.

Built by `calcofi4r::cc_grid_build()` (calcofi4r's `cc_grid`), with the rules and the evidence in
[`explore_grid_voronoi`](https://calcofi.io/workflows/explore_grid_voronoi.html).

- **Keys.** The form is unchanged (`st{station}-ln{line}`, `_hist` for a kept historical cell);
  a station cell is named for its station, decimals as listed (`st26.7-ln93.3`, `st27.7-ln90`,
  `st26.4-ln93.4`). 29 keys are new and 22 retire. **196 of the previous 218 keys survive as
  names; for the 112 kept cells the name is the same water, for 84 it is an official station's
  cell whose polygon changed**: `st30-ln90` was the cell of four stations and keeps 52% of its
  water.
- **New table `grid_crosswalk`** (`prev_grid_key`, `grid_key`, `overlap_km2`, `prev_frac`,
  `grid_frac`; primary key the pair; `grid_key` → `grid`): every overlapping pair of a previous
  and a current cell, with the overlap area (EPSG:3310) and its share of each. All 218 previous
  keys are in it. Shares are of the whole cell and are not rescaled: 180 previous cells sum to
  one within 1e-6 and 38 fall short by the part of the cell that is land under the finer
  coastline, at most 2.2%. Each kept cell is an identity row (82 of the 112 with a share of
  exactly one).
- **`sample.grid_key` / `obs.grid_key`.** 188,384 of v2026.10.01's 1,469,239 `sample` rows (12.8%)
  have a different `grid_key` in this release, per dataset in the table below; without the 3,255
  NULL keys DIC gains it is 12.6%. On v2026.10.01's positions alone the share was 12.7% (8.2% of
  rows before 1984, 17.2% from 1984), 5.4% to a cell that is not their previous cell renamed; all
  of them inside the official pattern: 34% of the rows in nearshore standard cells, 1% in offshore
  standard ones, none in a kept cell. No row that had a cell loses it, and 5 gain one (2
  `farallon_bird-mammal`, 1 `sio_pic-zooplankton`, 2 `swfsc_cufes`).
- **Assignment is deterministic.** `assign_grid_key()` took `LIMIT 1` with no order, so a position
  on an edge two cells share keyed to either; it is now the key that sorts first, and
  `calcofi4r::cc_grid_key()` is the same rule in R (identical on all 226,762 distinct `sample`
  positions and on every cell vertex).
- **New gates.** `check_grid_key_assignment()` recomputes the cell of every `sample` position and
  stops the release on a key that is not that cell. It is what catches an ingest staged against
  the previous grid: of v2026.10.01's keys, 185,761 name another cell of the new grid and 59,688
  of those are surviving names that pass the foreign-key check. `check_grid_crosswalk()` gates
  the crosswalk. At the re-stage `check_grid_key_assignment()` passes on the staged shards of all
  21 datasets: 0 of 1,479,442 `sample` rows carry a key that is not the cell of their position
  (the 409 `calcofi_phytoplankton` rows are unkeyed by design). It reads the `grid` shard the
  ingests write, which is `cc_grid` (225 of 225 cells equal at 1e-9), not a grid rebuilt from text,
  which puts 91 positions on a shared edge in the other cell.
- **Not single-piece everywhere.** 13 kept cells are in several pieces, as 10 of them already
  were (cells that span the Baja California peninsula): keeping them as they were is what keeps
  every historical key. One station cell, `st53-ln60`, carries 21 km² of Tomales Bay as a
  detached part: that water was in a replaced cell and opens to the sea only through a kept one.
- **Unchanged:** the climatology is keyed on `site_key` and no mean moves; `climatology.grid_key`
  (the station's modal cell) takes a new label on about one row in nine.

**Rows whose `grid_key` changed, per dataset** (`sample`, this release against v2026.10.01):

| dataset | rows (v2026.10.01) | from v2026.10.01's positions | this release |
|---|---:|---:|---:|
| `calcofi_bottle` | 931,015 | 89,194 (9.6%) | 89,194 (9.6%) |
| `swfsc_ichthyo` | 213,122 | 32,659 (15.3%) | 32,034 (15.0%) |
| `sio_pic-zooplankton` | 82,343 | 13,280 (16.1%) | 13,280 (16.1%) |
| `calcofi_mets` | 77,791 | 19,345 (24.9%) | 19,345 (24.9%) |
| `farallon_bird-mammal` | 64,421 | 10,777 (16.7%) | 10,777 (16.7%) |
| `swfsc_cufes` | 49,572 | 9,227 (18.6%) | 9,224 (18.6%) |
| `calcofi_ctd-cast` | 19,330 | 4,791 (24.8%) | 4,791 (24.8%) |
| `cce-lter_picoplankton-bacteria` | 16,017 | 3,375 (21.1%) | 3,375 (21.1%) |
| `cce-lter_euphausiids` | 7,482 | 1,954 (26.1%) | 1,954 (26.1%) |
| `calcofi_dic` | 3,261 | 768 (23.6%) | 3,258 (99.9%) |
| `calcofi_phyllosoma` | 1,859 | 712 (38.3%) | 712 (38.3%) |
| `cce-lter_zooscan` | 1,483 | 300 (20.2%) | 300 (20.2%) |
| `cdfw_dungeness-crab` | 526 | 51 (9.7%) | 51 (9.7%) |
| `cce-lter_zoodb` | 506 | 73 (14.4%) | 73 (14.4%) |
| `calcofi_phytoplankton` | 409 | 0 (ungridded) | 0 (0.0%) |
| `sio_mesopelagic-fish` | 102 | 16 (15.7%) | 16 (15.7%) |
| **all** | 1,469,239 | 186,522 (12.7%) | 188,384 (12.8%) |

"This release" is the count of `sample` rows whose `grid_key` differs from v2026.10.01's on the
same `sample_key` (NULL counts as a value). The middle column is v2026.10.01's own positions keyed
against the new grid (`explore_grid_voronoi`, gate 5). The two agree row for row on 13 of the 16
datasets (`calcofi_phytoplankton`, which has no grid key, included). The three that differ were
re-staged for another reason:

- `swfsc_ichthyo`: the 3,385 rows of the two 1982 cruises leave and 2,521 nets arrive, so the
  count falls on the rows that remain: 32,034 = 8,693 sites + 11,563 tows + 11,778 nets, none
  gaining or losing a key (the leaving rows held 634 of the 32,668 changes recomputed on the final
  grid).
- `swfsc_cufes`: compared on (time, position), because every `sample_key` is rebuilt; 9,224 of the
  9,227, and the other 3 left with the 1,583 samples SWFSC removed.
- `calcofi_dic`: 3,255 of its 3,261 rows had no `grid_key` and now have one (see "DIC: every
  sample with a position carries a `grid_key`"), and 3 of the 6 that had one change with the grid:
  3,258 differ, against 768 on positions alone.

Overall 188,384 against the 186,522 from positions: DIC's fill adds 2,490, and the ichthyo and
CUFES rows that left take away 625 and 3 (net +1,862). Without DIC's NULL fills it is 185,129
(12.6%).

**Consumers:** a `grid_key` stored from an earlier release (a URL, a cache, a per-cell statistic)
must be mapped through `grid_crosswalk`, not matched by name. `grid.station` and `grid.line` are
no longer whole numbers for some cells, and seven lines hold a single station (81.7, 81.8, 85.4,
86.8, 88.5, 91.7, 93.4: six SCCOOS stations and the rosette station 81.8 46.9), so a section
along line 93.3 no longer includes station 93.4 26.4 and code that rounds a line or matches it
within 0.5 picks up 93.4 with 93.3. `grid.geom_ctr` (`lon_ctr` / `lat_ctr` in `grid.geojson`) is
the station, not a centroid. `grid.geojson` grows from 7,474 to 31,660 vertices. `grid.geom` is
still a mix of polygons and multipolygons. `calcofi4r::cc_grid*` change with it (`sta_lin` /
`sta_pos` are doubles; `cc_grid_v1` is the previous grid).

## CTD cruise 2607: the bottle-corrected preliminary file brings corrected salinity, oxygen, chlorophyll and nitrate estimates, bottle values and per-cast products on all 72 casts

v2026.10.01 carried cruise 2026-07-3322 (2607SH) from the corrected *Preliminary CTD* file, with no
bottle merge. This release reads the *Preliminary CTD & Bottle* file: all 144 of the cruise's
`sample` rows go from `data_stage = preliminary_without_bottle` to `preliminary_with_bottle`, and
the cruise goes from 69,617 to 155,693 `obs` rows and from 1,464,396 to 2,356,899 `obs_ctd_full`
rows. What a user gains is the corrected series that file carries: the cruise-corrected,
station-corrected and bottle series arrive (86,138 `obs` and 897,033 `obs_ctd_full` rows added,
2,823 and 44,843 changed, 62 and 4,530 `est_nitrate_cruise_corr` values removed), and all 72 casts
carry the per-cast products (mixed-layer depth 10.1 to 55.1 m, median 16.8 m; `chl_max`,
`chl_max_depth`, `chl_integrated`, `chl_integrated_depth`). The sensor values already published are
unchanged: 3,724 temperature pairs matched on sample and depth differ by at most 0.0000 °C.

Against the cast's own bottles the corrections look sound: salinity agrees to a median 0.0041
(95th percentile 0.023) PSS-78 on the upcast, and station-corrected oxygen to a median 0.050 mL/L
(95th percentile 0.22). Nothing published is outside a physical range.

**Four gaps, recorded in the cruise's first-look checks, come with the provider's file:**

- **No near-surface nitrate estimate below 0 is published.** No `est_nitrate_*` value is 0 or
  negative (0 of 45,063 station-corrected values in the 1 m table), so where the estimate read
  below 0 the profile is missing: 28 of the 60 casts with station-corrected nitrate have no value
  above 10 m, 24 none above 30 m. The gap is depleted water (bottles at 0–30 m read a median 0.05
  µmol/L), not missing water; in a section it is a blank band over the nitracline offshore.
- **Station-corrected nitrate is absent on 12 of the 72 casts**, six of them consecutive on line 90
  (stations 110, 100, 90, 80, 70, 60); the cruise-corrected series is absent on 5.
- **Every pH value is flagged 8 (questionable) by the provider**: 3,724 thinned values go from no
  flag in v2026.10.01 to 8, and all 56,993 in the 1 m table; the values are unchanged.
- **Estimated chlorophyll has holes**: 125 interior 1 m bins are missing on 5 casts, and 5 casts
  that reach 199 m stop short of it; no value is 0 or below. `chl_integrated` sums only the bins
  present, so `chl_integrated_depth` is below 199 m on 23 casts, most of them shallow nearshore
  casts.

**Consumers:** `cc_qual_ok_sql()` now removes every 2607 pH value (all are flagged 8), where it
removed none in v2026.10.01; a nitrate or chlorophyll section of this cruise has the blank bands
described above.

## CTD casts: one copy per file, casts tested by their median position, two stations repaired, pigment floors (#131)

Five defects in `ingest_calcofi_ctd-cast.qmd` found by auditing v2026.10.01 against the provider's
`*_CTDBTL_*` files (CalCOFI/workflows#131).

- **One copy of each file (2204SH).** The archive holds the bottle-merged file twice, `db-csvs/`
  (May 2022) and `csvs-plots/` (February 2025 re-export: nutrients, `BTL_Temp`, 559 more `OxBuM`,
  corrected `Ox*uM_StaCorr`; times to the minute, SPAR/PAR to three figures). Both were read and,
  writing the time differently, both survived dedup: **2,941,303 duplicated keys** in `obs` +
  `obs_ctd_full`. Where a May 2022 scan fell on a whole minute the keys matched and the older copy
  won the tiebreak: 14 bottles lost nutrients, `BTL_Temp` and `OxBuM`, the **92 missing values**.
  Now the re-export alone is read (`CTD_COPY_PREFER`; seven other archives hold byte-identical
  copies and keep the shortest path, as dedup did). The re-export also drops 7 shallow bottles and
  moves one, which leave with the old copy.
- **Distance filter on the cast's median position.** A cast within 10 km of its station keeps every
  scan; a scan more than 0.05 deg from the median (a GPS glitch) keeps its values at the median
  position. A cast whose median fails keeps the old per-scan test. Restores 2404SH's 626 glitch
  scans (11 bottles) and GPS-glitched scans on 0801JD, 0711NH, 0310NH, 1507OC and 10 other cruises.
- **Stations.** 2204SH casts 094/095 write line 066.3 but sit on 063.3 (`CTD_STATION_OVERRIDE`,
  questions.csv Q43); 2504SH cast 045 is a real occupation 11.0 km off 083.3 039.4, kept at its
  true position (`CTD_OFF_STATION_KEEP`).
- **Pigment floors.** `btl_chlorophyll_a` -1 and `btl_phaeopigment` -5, the floors `calcofi_bottle`
  declares; near-zero negative readings return, -99 still falls.
- **Mis-filed upcasts (1604SH, 2105SH).** Direction comes from the Cast_ID; seven upcasts filed in
  the downcast file stop doubling (**75,310 duplicated keys**).
- **Ratchets.** A (cast, depth) read twice stops the render outside `CTD_DUP_SCAN_CRUISES`;
  `CTD_DUP_SCAN_MAX` holds the cruises still open (1501NH `dualTCO/` re-processing, 9510NH /
  9504NH extra casts reusing cast numbers, six with 1-177 scans: 1,951,755 keys) to their count;
  they are tracked in CalCOFI/workflows#134.

**Measured** (`diff_stage_vs_release()` per cruise on the 2026-10-04 re-stage against v2026.10.01;
`obs` 18,843,115 → 18,781,256 rows and `obs_ctd_full` 284,379,888 → 282,680,638; the diff ignores
`grid_key`):

| table | added | removed | changed | duplicated keys |
|---|---:|---:|---:|---:|
| `obs` | 107,725 | 169,584 | 15,706 | 282,256 → 122,662 |
| `obs_ctd_full` | 1,170,385 | 2,869,635 | 366,029 | 4,686,112 → 1,829,093 |

Duplicated keys in the two tables together go from 4,968,368 to 1,951,755. The rules were first run
on the source files of the 39 affected cruises by a mini-pipeline that reproduces v2026.10.01's
`obs` and `obs_ctd_full` row for row under the old rules (`obs` +21,587 / −169,369 / ~12,882;
`obs_ctd_full` +273,352 / −2,863,345 / ~321,217). It excluded two things, and, cell by cell
(cruise × type), every difference from the measurement is one of them:

- **Cruise 2607's new file** (2026-07-3322; see the section on it): `obs` +86,138 / −62 / ~2,823,
  `obs_ctd_full` +897,033 / −4,530 / ~44,843, and all 4,127 (`obs`) and 66,846 (`obs_ctd_full`)
  quality-code changes of the two tables.
- **The depth-constant guard** (next section): `obs` −153 / ~3, `obs_ctd_full` −1,760 / ~31, in
  eight cruise × series cells.

Prediction + 2607 + guard equals the measurement exactly for every added and removed count. The
changed counts are 2 (`obs`) and 62 (`obs_ctd_full`) lower than that sum, all `spar` and `par` on
2022-04-3322; that residual (0.02% of the changed values) is unexplained, and no row added or
removed differs. The duplicated keys fall by exactly what the mini-pipeline gave, 159,594 in `obs`
and 2,857,019 in `obs_ctd_full`; the 1,951,755 that remain are the keys `CTD_DUP_SCAN_MAX` holds
open. Bottle-grain `obs` rows (`btl_*`, `salinity_btl`, `oxygen_btl_*`) equal the prediction
cruise by cruise: 2022-04 +303 / −3,409, 2024-04 +127, 2025-04 +57, 2008-01 +840, 2007-11 +346,
2016-04 −364, 2021-05 −176.

`sample` goes 19,330 → 19,336 (six casts arrive, four on 2022-04-3322 and two on 2025-04-3322; none
leaves); 50 casts differ in position or time (21 of them on 2008-01-31JD); `grid_key` changes on
4,791 of the 19,330.

## CTD: derived series that hold one value at every depth are withheld

A series can be in bounds, unflagged and still not a profile. A census of every ctd-cast downcast
CSV (`libs/census_depth_constant_ctd.R` → `data/qc/ctd_depth_constant_census.csv`; a cast is judged
with at least 6 values over at least 50 m and is constant when its range is below 1e-9) found the
provider's `EstNO3_CruiseCorr` (`est_nitrate_cruise_corr`) is **one value over the whole cast on 441
of 5,066 judged casts (8.7%), across 20 of 76 cruises, and on every judged cast of seven**
(2304SH, 2504SH, 2301RL, 2307SR, 2105SH, 2411SR, 0810NH), while `EstNO3_StaCorr` on the same casts
varies (0 of 4,241). Mostly exact zeros, the rest a per-cast offset (Rasmus Swalethorp's
transect-plotter screenshot of line 93.3 showed vertical stripes). The same shape is in
`Ox1uM_CruiseCorr` (329 casts of 9,837, three cruises), `OxAveuM_StaCorr` (124 of 4,321, three
cruises) and a handful of casts in `EstChl_*` and the other `Ox*_StaCorr` columns (2-8 each);
`Salt*_Corr`, `Ox*_CruiseCorr` (other than `Ox1uM`) and `EstNO3_StaCorr` have none.

`ingest_calcofi_ctd-cast.qmd` now calls `calcofi4db::check_depth_constant_series()` (4.17.3) after
the accepted flags and overrides and before the sensor-pair averages, and **drops** those
(cast, series) values (dropped, not flagged); a sensor-pair average that rested on a withheld
sensor is rebuilt from the other. `questions.csv` Q42 asks the CTD team whether `EstNO3_CruiseCorr`
is a per-cast offset in these files and whether to withhold or recompute it.

**What the render dropped** (the ctd-cast render of 2026-10-04, `data/qc/ctd_depth_constant_dropped.csv`):
eight cruise × series cells on four cruises, every withheld value an exact 0. "Values withheld"
counts every depth of those casts, including values v2026.10.01 never held, so it exceeds what
leaves the release.

| cruise | series | casts | values withheld | removed from `obs_ctd_full` |
|---|---|---:|---:|---:|
| 2015-01-32NM | `est_chlorophyll_a_sta_corr` | 2 | 472 | 115 |
| 2018-10-33P4 | `est_chlorophyll_a_sta_corr` | 3 | 472 | 173 |
| 2018-10-33P4 | `est_nitrate_cruise_corr` | 3 | 536 | 111 |
| 2022-04-3322 | `est_chlorophyll_a_sta_corr` | 3 | 472 | 184 |
| 2022-04-3322 | `oxygen_umol_kg_1_sta_corr` | 4 | 229 | 229 |
| 2022-04-3322 | `oxygen_umol_kg_2_sta_corr` | 5 | 294 | 294 |
| 2022-04-3322 | `oxygen_umol_kg_ave_sta_corr` | 4 | 229 | 229 |
| 2025-04-3322 | `est_nitrate_cruise_corr` | 8 | 536 | 425 |

Against v2026.10.01 that is 1,760 `obs_ctd_full` rows removed (115 + 173 + 111 + 184 + 229 + 294 +
229 + 425) and 153 `obs` rows (16 + 24 + 22 + 27 + 6 + 58); 31 `obs_ctd_full` and 3 `obs` values
change, `oxygen_umol_kg_ave_sta_corr` on 2022-04-3322 rebuilt from the other sensor. The census
above counted 441 casts of `EstNO3_CruiseCorr` alone, across 20 cruises; the cells in the table
are the ones that first render withheld.

In total the corrected guard removes 800,651 `obs_ctd_full` values and 44,054 `obs` values and
changes 7,920 and 619 (the rebuilt averages); 532 and 77 values the first render withheld return.

**Why only 32, and the second test.** The chunk grouped by
`ctd_cast_uuid`, which hashes each scan's time, so a "cast" held one value except in
minute-resolution files, and the 32 cells were stretches of a cast inside one minute. It now
judges `(cruise_key, cast_key, cast_dir)`, one direction of one occupation, with two tests
(calcofi4db: `check_depth_constant_series()` with a composite `cast_col`, and the new
`check_zero_runs()`):

1. **whole cast constant**: >= 6 values over >= 50 m, range below 1e-9, every judged series;
2. **a run of exact zeros within a cast**: >= 6 consecutive zeros over >= 50 m (a step of
   <= 5 m inside a run), the run only, on the bottle-corrected oxygen and salinity. Not on
   estimated nitrate or chlorophyll: their zeros are the estimate clipped at zero where the
   quantity vanishes (nitrate's long zero runs start at the surface, 623 of 700, beside
   ~0.1 µM; chlorophyll's reach the 200 m end of its range below the chlorophyll layer, 1,259 of
   1,480, beside ~0.003 µg/L). Station-corrected oxygen ramps to 0 where its per-cast
   regression fails (2408SR cast 033: sensor 26 µmol/kg at 322 m, 0.0 from 322 to 517 m).

Measured on the re-render of 2026-10-04 (finished 21:33), as rows removed against the staging build
of that afternoon, which carried the 32-cell version. The prediction made from the wrangling
database matched exactly on six series and to within 82 rows on the other three (cruise 2204SH,
whose runs the earlier deletions had split in that database):

| series | test | casts (D + U) | cruises | `obs_ctd_full` | `obs` |
|---|---|---:|---:|---:|---:|
| `est_nitrate_cruise_corr` | whole cast | 864 | 21 | 365,573 | 28,917 |
| `oxygen_umol_kg_1_cruise_corr` | whole cast | 391 | 3 | 180,561 | (not canonical) |
| `est_chlorophyll_a_sta_corr` | whole cast | 8 | 3 | 1,596 | 144 |
| `oxygen_umol_kg_1_sta_corr` | both | 16 + 195 runs | 20 | 36,390 | (not canonical) |
| `oxygen_umol_kg_2_sta_corr` | both | 10 + 210 runs | 20 | 34,147 | (not canonical) |
| `oxygen_ml_l_1_sta_corr` | both | 6 + 40 runs | 19 | 13,099 | 979 |
| `oxygen_ml_l_2_sta_corr` | both | 7 + 48 runs | 16 | 13,407 | 1,189 |
| `oxygen_umol_kg_ave_sta_corr` | rebuilt from its sensors | | | 142,742 (+5,343 changed) | 11,681 (+357 changed) |
| `oxygen_ml_l_ave_sta_corr` | rebuilt from its sensors | | | 13,136 (+2,577 changed) | 1,144 (+262 changed) |

The averages are rebuilt from the sensors that remain, so they follow the sensors: an average
whose sensors are both withheld goes, one with a single sensor left becomes that sensor instead of
its mean with 0 (178 + 42 casts change, by up to 328 µmol/kg / 7.5 mL/L). Downcasts of
`est_nitrate_cruise_corr`: 435 against the census's 441 (the census counts 2105SH's two upcasts
filed in the downcast file and the duplicate copies of 0707, 1701). Every value either test
withholds outside `est_nitrate_cruise_corr` is an exact 0, so no real near-constant profile is
caught. Of the 1,051 values the 2026-10-04 render withheld on 2204SH and 1501NH, the 752 oxygen
values stay withheld (zero runs); the 299 `est_chlorophyll_a_sta_corr` zeros return. ctd-derived:
4 casts lose their four `chl_*` values (all-zero `est_chlorophyll_a_sta_corr`); `sigma_theta_ave`,
spice and the mixed-layer depths rest on temperature and salinity, which neither test touches.

## CTD derived products: the CTD team's mixed-layer depth and chlorophyll-maximum definitions

`calcofi_ctd-derived` now computes its per-cast products by the definitions Rasmus Swalethorp gave on
2026-09-23 (questions.csv Q01, Q02; adopted 2026-10-01; CalCOFI/workflows#101, #102). v2026.10.01
shipped interim choices, so **the headline mixed-layer depth changes on every cast that
has one, and `chl_max` and `chl_integrated` on nearly every one** (8,792 of 9,008 and 8,897 of
8,921 casts); the table below has every type.

- **Mixed-layer depth: a new headline key, `mld_sigma_theta_002`.** It is the depth at which
  sigma-theta is 0.02 kg m⁻³ greater than at 10 m, the CalCOFI legacy definition. The interim
  headline **`mld_sigma_theta_003` (Δσθ 0.03) is retired**: its registry row stays, marked
  `RETIRED` with `is_canonical = FALSE`, and no row carries it. The key is new rather than reused
  because the old name states its 0.03 threshold. A consumer that asked for
  `mld_sigma_theta_003` by name must switch; the Explorer reads its per-cast list from the registry
  and needs no change. `mld_sigma_theta_0125` and `mld_temperature_02` are unchanged, now described
  as alternatives to the headline. A cast that starts below 10 m, or never crosses the threshold,
  still has no value.
- **`chl_max_depth` / `chl_max`** (same keys) are the depth and value of the highest **3 m running
  mean** of `est_chlorophyll_a_sta_corr`. v2026.10.01 used a 5 m running median. `chl_max` is now
  the mean at that depth.
- **`chl_integrated`** (same key) is the **sum of the 1 m bins** over the top 200 m, or to the
  bottom on shallower casts. v2026.10.01 integrated with trapezoids, so values move slightly.
  `chl_integrated_depth` is unchanged.
- **Registry fix:** the nine `calcofi_ctd-derived` types (`spiciness0`, `sigma_theta_ave`, the MLD
  and chlorophyll types) listed `calcofi_ctd-cast` as their `_source_datasets`. They now name the
  dataset that publishes them, `calcofi_ctd-derived`.
- **`measurements.json` lists the per-cast types.** The mixed-layer depths, `chl_max_depth`,
  `chl_max`, `chl_integrated` and `chl_integrated_depth` each get an entry with `grain: "sample"`,
  so calcofi.io can give them a page. `counts.sample_measurement_rows` counts their rows.
- **Correction to v2026.10.01's notes:** that section listed `ctd_geostrophic` as a new table, but
  `release_database.qmd` did not publish it, and it is not in this release either. It is still
  computed and staged, pending questions Q03/Q04 (CalCOFI/workflows#103). `datasets.json` no longer
  lists it among the dataset's tables.

**Per-type change against v2026.10.01** (`diff_stage_vs_release()` on the 2026-10-04 re-stage; casts
= casts with a value, changed = the same cast with a different value, largest change in the type's
unit):

| measurement_type | casts v2026.10.01 | casts now | changed | largest change |
|---|---:|---:|---|---:|
| `mld_sigma_theta_002` (new; vs `mld_sigma_theta_003`) | 0 (9,078 had `_003`) | 9,180 | all 9,078 casts that had a `_003` differ from it (median 0.73 m) | 79.0 m |
| `mld_sigma_theta_003` (retired) | 9,078 | 0 | — | — |
| `chl_max_depth` | 9,008 | 9,083 | 5,649 | 88 m |
| `chl_max` | 9,008 | 9,083 | 8,792 | 35.0 |
| `chl_integrated` | 8,921 | 9,000 | 8,897 | 24.7 |
| `chl_integrated_depth` | 8,921 | 9,000 | 8 | 64 m |
| `mld_sigma_theta_0125` | 8,921 | 8,997 | 12 | 27.0 m |
| `mld_temperature_02` | 9,419 | 9,423 | 12 | 19.8 m |

Casts gain a value (79 `chl_integrated` and `chl_integrated_depth`, 75 `chl_max` and
`chl_max_depth`, 76 `mld_sigma_theta_0125`, 4 `mld_temperature_02`, 9,180 `mld_sigma_theta_002`);
no value of those types is removed or blanked. The `obs` series `sigma_theta_ave` goes 663,106 →
668,279 rows (+5,550, −377, none changed) and `spiciness0` 663,077 → 668,250 (+5,550, −377, 19
changed by at most 1.7e-5).

## CTD casts: two provider questions on bottle values after 2021-05

`calcofi_bottle` ends 2021-05-13, where the provider's bottle database ends; later bottle values
reach the release only as the `btl_*` types on `calcofi_ctd-cast`, from preliminary CTD + bottle
files and with no quality code (the source files carry no flag column for any bottle value).
Two `proposed` questions go to the provider (`metadata/calcofi/ctd-cast/questions.csv` Q40, Q41):
whether `btl_*` values are equivalent to the bottle database for 2021 onward, and whether a bottle
database later than 2021-05 is available or scheduled. No data changes.

## Ichthyoplankton: cruises 198202JD and 198212JD leave (swfsc_ichthyo_09)

SWFSC (Ed Weber, 2026-09-25) moved cruises **198202JD** and **198212JD** (`1982-02-31JD`,
`1982-12-31JD`) back to its staging schema: they were sorted for anchovy only, so every other taxon
read as a zero catch. The 2026-09-26 source export no longer contains them, so the re-stage drops
them: 1,128 `site` (61,104 → 59,976), 1,112 `tow` (75,506 → 74,394) and 1,145 `net` `sample` rows; 1,100 `obs` rows (all `abundance`:
1,055 on 1982-02, 45 on 1982-12); 1,054 `stage` and 1,308 `body_length` `obs_attribute` rows; and
1,145 each of `std_haul_factor`, `prop_sorted` and `volume_sampled` `sample_measurement` rows.
`swfsc_ichthyo` `obs` goes 482,250 → 481,150 on these cruises alone (487,616 with the nets added
in the next section). All of these counts equal the 2026-10-04 re-stage's. The ingest now asserts both cruises are absent from
what it loads. **Zero handling is unchanged:** a tow with no row for a taxon is a true zero and stays
in the denominator (the provider: "the others are true zeros and have valid positive zooplankton
volumes"). Both cruises leave `cruise`. One consequence reaches another dataset (see "Euphausiids: 40 tows of
February 1982 have no `cruise_key`").

## Ichthyoplankton: the source is SWFSC's 2026-09-26 export; v2026.09.11 to v2026.10.01 carried the 2026-09-04 ingest

From v2026.09.11 to v2026.10.01 every release shipped the `swfsc_ichthyo` shard staged on
2026-09-04, and its `grid` from 2026-06-07. Each provider export after that changed the source's
shape (first `ShipLookup.ShipIces`, then the 2026-09-26 export's TitleCase tables), the ingest's
integrity check stopped the notebook, and the halt was silent: the render exited 0 and the
pipeline recorded the ingest as built. The check now fails the render (calcofi4db, development
version), and the ingest reads the 2026-09-26 export. What changes for a user, measured against
v2026.10.01:

- **The two 1982 staging cruises leave**, exactly as in the section above (1,128 sites, 1,112
  tows, 1,145 nets; 1,100 `obs`; 1,054 egg `stage` and 1,308 `body_length` rows).
- **2,521 nets are added** to existing tows (2,470 port-side nets of bongo tows, 48 starboard, 3
  unsided; on 47 cruises 1977-12 to 2013-04, 1,229 of them in 1977-12 to 1978-08), with their effort (2,521 each of
  `volume_sampled`, `std_haul_factor`, `prop_sorted`; 23 more of each plankton biomass) and their
  catch: 6,469 `obs` rows (297 egg, 5,767 larva, 405 invertebrate; 6,491 before the pairs below are
  summed), 765 `body_length` and 10 larva `stage` rows. No site or tow is added: the nets lie on
  2,494 existing tows.
- **32 larval counts are corrected** by the provider (e.g. one net's northern anchovy 178 → 225),
  2 `body_length` and 8 larva `stage` counts change, and 1 larva `stage` row is added on an existing
  net.
- **629 larval `stage` rows leave** (tally 29,498, on 69 cruises 1984-01 to 2019-04): the export
  replaced `larvaesize` + `larvaestage` with one `LarvaeMeasured` table, and these (net, species)
  pairs have measured larvae but none with a stage. Asked: `swfsc_ichthyo_18`. 974 measured rows
  (tally 2,320, lengths only) name no larva count row and cannot be placed: flagged, not released
  (`swfsc_ichthyo_17`).
- **Egg stages 12-15 leave** (`swfsc_ichthyo_02`; Ben Best, 2026-10-01): v2026.10.01 published 790
  egg `stage` rows (2,029 eggs) on a scale that ends at 11; the 2026-09-26 export holds 669 (1,756
  eggs), now screened out and listed in `data/flagged/egg_stage_12_15_screened.csv`. They are not
  only Dover and Rex sole: 1,238 of the eggs are northern anchovy and 400 Pacific sardine at stage
  12 (asked: `swfsc_ichthyo_22`). Egg abundance totals are unchanged.
- **Counts are summed by AphiaID** (`swfsc_ichthyo_04`/`_05`/`_13`; "aggregate by AphiaID", Bill's
  taxonomy stands): 31 species codes share 13 `taxon_key`s (e.g. 683 *Sebastes* and 3023 *S.
  crocotulus*; 788 *S. leptorhynchus* and 792 *S. californiensis*, which the source gives one
  AphiaID). Where two of them were counted in one net their rows are now one: 25 such pairs (22 of
  them on the new nets), so `obs` has no duplicated (sample, taxon, life stage) any more
  (v2026.10.01 had 3). The final count is 482,250 − 1,100 + 6,491 − 25 = 487,616. Every code keeps
  its own `dataset_taxon` row and verbatim name; **no `taxon_key` changes**. `ds_source_json` now
  holds the AphiaID the source gave: 11 codes whose AphiaID WoRMS has superseded (e.g.
  *Myctophum lychnobium* 272723 → key `worms:1888085` *Dasyscopelus lychnobius*) used to show the
  accepted id there.
- **`depth_max_m` of every ichthyo tow and net is `Net.NetDepth`**, the maximum possible depth of
  the net, nominal (`swfsc_ichthyo_08`/`_19`): 61,625 of 74,394 tows and 65,128 of 77,888 nets
  (Manta surface tows have none); `obs_bio`'s fallback depth for ichthyo follows. Where the sea
  floor is shallower the net did not reach it: 210 stations; the release counts these apart from
  depth errors, with their own ratchet (210).
- **New: `fish`**, SWFSC's Fish table (fish grown past the larval stage): 10,796 rows, 18,789 fish
  on 7,179 nets, 240 species codes, keyed (`sample_key`, `species_id`) with `taxon_key`. Not in
  `obs` until its life stage and overlap with the larval count are known (`swfsc_ichthyo_20`).
- **New: `ship_ices`** on `ship` and `cruise`, beside `ship_nodc` (`swfsc_ichthyo_14`). Keys are
  unchanged (`cruise_key` stays YYYY-MM-NODC); the codes differ for one ship, FROSTI (NODC OIFS,
  ICES 18DN).
- `swfsc_ichthyo` `obs` goes 482,250 → 487,616; `obs_attribute` `body_length` 241,871 → 241,328,
  `stage` 128,107 → 125,766; `sample` 213,122 → 212,258; `cruise` 691 → 694 rows (the two 1982
  cruises leave; 1998-03, 1998-05 and 1998-06 JD and 2017-07 and 2018-07 Lasker arrive without
  stations: they are CUFES-only cruises, `Cufes.CruiseId` names them).
- **`grid` is the rebuilt 225-cell grid** (identical to `calcofi4r::cc_grid` 1.25.0, see the grid
  section above): with it 8,693 ichthyo sites (11,563 tows, 11,778 nets) change `grid_key`; none
  gains or loses one. 2,084 sites off the grid (ETP and elsewhere, `swfsc_ichthyo_07`) are kept
  with a NULL `grid_key`.
- **Zero catches are true zeros** (`swfsc_ichthyo_09`): 6,302 of 74,394 tows caught nothing and stay
  as samples with their effort; every one with a net has a positive volume. Net effort is SWFSC's
  own (the standard haul factor is not recomputed) and none is missing.
- **Measured at the 2026-10-04 re-stage** (`swfsc_ichthyo` re-staged from the 2026-09-26 export;
  the figures a reply to SWFSC can quote). The counts above agree with the stage, except the
  6,491 → 6,469 new-net `obs` rows, which the summed pairs explain. `sample` 213,122 → 212,258
  (`net` 76,512 → 77,888: 2,521 added to 2,494 existing tows on 47 cruises 1977-12-31JD to
  2013-04-3322, 1,145 leaving with the 1982 cruises; 0 sites or tows added). No `taxon_key`
  changes. `body_length` 241,871 → 241,328 (+765, −1,308, 2 changed); `stage` 128,107 → 125,766
  (larva +11, −629 with a tally of 29,498, 8 changed; egg −1,723 = 1,054 on the 1982 cruises + 669
  at stages 12–15, tally 1,756 eggs, none left at stage 12 or above); `sample_measurement`
  320,110 → 324,284. 9 of the 6,302 zero-catch tows have no net record, and every net of the
  others has a positive `volume_sampled` (as do all 77,888 nets). The 2,084 off-grid sites (2,720
  tows, 2,720 nets) all have a position. `fish` carries a `taxon_key` on every row. `grid_key`
  changes on 8,693 sites, 11,563 tows and 11,778 nets (32,034), none gained or lost; 1998-03,
  1998-05, 1998-06 JD, 2017-07 and 2018-07 arrive in `cruise` (694 rows).
- **Not ingested**: `Cufes` (another change repoints `ingest_swfsc_cufes.qmd` at it),
  `SpeciesItisLookup`, `SpeciesWormsLookup` (used to check the keys,
  `data/flagged/species_worms_lookup_check.csv`), `PreservativeLookup`, and `Station`
  arrival/departure times, bottom depth and bucket temperature.

## CUFES: the source is SWFSC's own export, and eggs per m³ are published

`swfsc_cufes` was read from NOAA CoastWatch ERDDAP (`erdCalCOFIcufes`). It now reads `Cufes.csv`
from SWFSC's CSV export of its CalCOFI database (2026-09-26, Ed Weber), where each sample carries
its `CufesId` and the `CruiseId` of its cruise. Record by record, the export holds 47,989 of
ERDDAP's 49,572 samples. Where both have a sample, its times and egg counts are identical, and its
positions and environment differ by no more than float rounding (≤ 1.5e-5). Both run from
1996-03-15 to 2022-04-27. Measured against v2026.10.01:

- **1,583 samples leave** (9,016 `abundance` rows; 18,218 eggs, 15,252 of them "other fish").
  1,563 have no position at either end, and SWFSC removed them at source (`swfsc_cufes_04`).
  They include all of cruises 1998-09, 1999-08 and 2000-01 New Horizon. The other 20 have a stop
  position only, and v2026.10.01 placed them there (asked: `swfsc_cufes_09`). Every remaining
  sample has a position.
- **A new measurement type, `egg_concentration`** (count/m³; 275,081 rows on all 47,989 samples,
  one per egg count, same taxon and `life_stage = egg`). It is Ed Weber's standardization
  (`swfsc_cufes_01`): eggs/m³ = (count / minutes sampled) / mean pump speed, with minutes =
  stop − start and the pump speed in m³/min (`swfsc_cufes_02`). It is computed only where the
  minutes and both pump speeds are positive, which every sample of this export is. The raw
  counts still publish as `abundance` (count), unchanged. One sample's stop pump speed reads
  40 m³/min (others 0.27–1.07), which makes its concentration about 30 times too low. It is
  published as shipped and asked about (`swfsc_cufes_10`).
- **Every sample has a `cruise_key`**, taken from the provider's `CruiseId` through
  `cruise.cruise_uuid`. Before, 5,053 had none, and 6,212 keys change: 5,049 are filled (on
  2017-07 and 2018-07 Lasker, 1998-03/05/06 and 1997-03 Jordan, and others). 1,163 move to the
  cruise SWFSC designates: 743 from 1998-02-31JD to 1998-03-31JD, and 420 from 1996-04-31JD to
  1996-03-31JD. The date-span rule (`resolve_cruise_key()`, span then the source's `Cruise`)
  gives the same key on all 47,989.
- **`sample_key` is built from `CufesId`** (`swfsc_cufes:underway:<CufesId>`, previously the
  ERDDAP row number), and `CufesId` is released as `sample.source_uuid`, as ichthyo's UUIDs are.
  Every CUFES `sample_key` changes.
- `grid_key`: 9,224 samples change cell. All of them come from the rebuilt 225-cell grid (section
  above), none from the new source. 754 samples (9,048 `obs` rows) lie outside the grid, against
  2,319 in v2026.10.01, most of which had no position at all.
- `swfsc_cufes` `sample` goes 49,572 → 47,989. `obs` goes 284,097 → 550,162 (`abundance`
  275,081 + `egg_concentration` 275,081). Taxa are unchanged: the six keys, now checked against
  SWFSC's `Species.csv` AphiaIDs. The underway temperature, salinity, wind and pump speed are
  still not published, as before.

Measured at the 2026-10-04 re-stage, comparing on datetime and position because every `sample_key`
changes (136 datetimes repeat, the position separates them): all 47,989 samples pair one to one
with v2026.10.01's on the same datetime and a position within 1e-4 degree, and none is added.
The 275,081 `abundance` rows that remain equal their v2026.10.01 values (0 changed); 206,893 of the
275,081 `egg_concentration` rows are 0, from zero counts, and the largest is 870.5 eggs m⁻³. Of
the 9,224 samples that change cell, 2 had none before.

## Three cetacean datasets: sightings, sonobuoy and eDNA (licence pending; provider asked)

`sio_cetacean-sightings`, `sio_cetacean-sonobuoy` and `sio_cetacean-edna` ship for the first time,
staged from CalCOFI/marmam-app at commit `7bc0e18` (CalCOFI/workflows#117). They ship **without a
settled licence or citation**: nothing is invented, the gap is recorded and the provider is asked
(`questions.csv` Q01/Q02 of each; sightings carries the EDI knb-lter-cce.262.2 terms and citation as
`custom`, sonobuoy and eDNA say `license: unknown` with an empty citation). `funding` is blank on all
three: the ONR award marmam-app names (N00014-22-1-2719, FY22) cannot have funded 2004-2012 data, and
the provider is asked what did.

- **`sio_cetacean-sightings`**: visual line-transect sightings and effort, quarterly cruises 2004-2022
  (effort through 2021, so 2022 sightings have no effort to normalise against, Q07). Staged shard: 8,087
  `sample` (1,980 `transect` effort segments + 6,107 `sighting`), 6,097 `obs` (`group_size`, one per
  counted sighting; the 10 sightings with a Best of 0 or blank keep their sample and publish no obs),
  1,980 `sample_measurement` (`transect_length`) and 19,086 `obs_attribute` rows (effort status, group
  size min/max, calf count). **Behaviour is held back**: the codes are bare numbers with no codebook, in
  the same `behavior` type that `farallon_bird-mammal` fills with words, so the 10,108 behaviour rows
  the staged shard carried are not published until the lab supplies the codebook (Q03). 67 cruises,
  all with a `cruise_key`. It leaves the catalog's holdings and enters as a released dataset.
- **`sio_cetacean-sonobuoy`**: hourly presence of blue, fin and humpback whale calls in sonobuoy
  recordings, 2004-2012. Staged shard: 4,206 `sample` (962 `deployment` + 3,244 `scan`, one analysed
  hour), 9,270 `obs` (`acoustic_presence`, 1,978 of them 1) and 2,229 `obs_attribute` (`call_type`);
  35 cruises, every hour with a `cruise_key`. The hydrophone depth is not recorded, so depth is NULL
  on every sample and obs, **not 0 m**. The 154 hours scanned only "adhoc" keep their sample and publish
  no presence value.
- **`sio_cetacean-edna`**: NCOG seawater eDNA screened for seven cetaceans, 2014-2016. Staged shard: 133
  `sample` (`water`, one per sample, each timed by its CalCOFI bottle cast) and 497 `obs`
  (`edna_presence`, 71 sequenced samples x 7 species, 15 detections). The 62 samples listed as "not
  sequenced, PCR negative" did not amplify: they stay as samples with **no** `edna_presence` rows, not
  zeros, until the provider says what a PCR negative means (Q04). `parent_sample_key` is NULL (every
  sample is a root).

What else changes for consumers:

- **`sample_type` gains `sighting`, `deployment`, `scan` (and `water`, `filter` with the eDNA datasets).**
- **`measurement_type` gains `acoustic_presence`, `calf_count`, `call_type`, `edna_presence`,
  `effort_status`, `group_size`, `group_size_max`, `group_size_min` and `transect_length`.**
  `behavior`'s `_source_datasets` names only `farallon_bird-mammal`: `sio_cetacean-sightings` publishes no behaviour row until its codebook arrives (Q03). `edna_presence` is emitted differently by the two eDNA datasets (see the `calcofi_2022-edna` section).
- **Counts pool across observer teams**: `sio_cetacean-sightings` and `farallon_bird-mammal` count
  cetaceans on the same cruises with independent observers, so summing the two counts some animals
  twice (both descriptions say so).
- `check_taxon_registries()` skips `taxon_override.csv` rows only for datasets held out of a release
  (`exclude = ds_excluded`, calcofi4db 4.17.2); these datasets are no longer among them.

Measured at the 2026-10-04 re-stage: `sio_cetacean-sightings` 8,087 `sample` (6,107 `sighting`, 1,980
`transect`), 6,097 `obs`, 19,086 `obs_attribute` (`calf_count` 3,159, `effort_status` 5,755,
`group_size_max` 5,091, `group_size_min` 5,081; no `behavior`) and 1,980 `sample_measurement`;
`sio_cetacean-sonobuoy` 4,206 `sample` (962 `deployment`, 3,244 `scan`), 9,270 `obs` (1,978 present),
2,229 `obs_attribute`, with depth NULL on every sample and `obs`; `sio_cetacean-edna` 133 `sample`
and 497 `obs` (15 detections).

## A new dataset: `calcofi_2022-edna`, vertebrate eDNA from the October 2022 cruise (detections only)

`ingest_calcofi_2022-edna.qmd` ingests the GBIF/OBIS Darwin Core Archive "CalCOFI October 2022
Vertebrate eDNA" (Patin and O'Donnell, version 1.2, doi:10.15468/n52j6r, CC BY 4.0; linked to Patin
et al. 2026): 47 water filters (`sample_type = 'filter'`, one per `parentEventID`) from CalCOFI/GEMCAP
stations on cruise 2022-10-33UD, 2022-10-13 to 2022-10-18, each run through a mitochondrial D-loop
assay (cetaceans) and/or a 12S rRNA MiFish assay (fish). Staged shard: 47 `sample`, 148 `obs`
(74 `edna_presence`, 51 `edna_reads_dloop`, 23 `edna_reads_12s`; 19 taxa) and 482
`sample_measurement` (co-collected nutrients, chlorophyll fluorescence, oxygen in mg/L, DNA
concentration, and the per-assay raw and filtered read totals).

**Detections only.** The source archive holds positive detections only, so the dataset publishes
`edna_presence = 1` and the read counts, and **the absence of a row is not a non-detection** here
(unlike `sio_cetacean-edna`, where 0 means not detected in a sequenced sample). Whether filters or
assay runs with no detection were omitted is asked of the provider (Q08, `high`, no longer a
blocker). Reads are a semi-quantitative signal of PCR-amplified DNA, not abundance, and are not
comparable between assays. Not yet linked: `site_key` and `parent_sample_key` are NULL on every
filter (CalCOFI/workflows#125). The shared `measurement_type` registry gains `edna_reads_dloop`,
`edna_reads_12s`, `edna_reads_raw_*`, `edna_reads_filtered_*`, `oxygen_mg_l` and
`dna_concentration`. `chl_fluor`, which `calcofi_mets` shares, gets a floor of its own (see the
section on it below).

Measured at the 2026-10-04 re-stage: 47 `sample` (`grid_key` and `cruise_key` on all 47, `site_key`
on none), 148 `obs` (74 `edna_presence`, all 1; 51 `edna_reads_dloop`; 23 `edna_reads_12s`) and 482
`sample_measurement` over 12 types.

## A new dataset: `cce-lter_iron`, dissolved iron on CalCOFI cruises, 2002–2004

`ingest_cce-lter_iron.qmd` ingests the CCE-LTER EDI package `knb-lter-cce.21.3` (Barbeau,
doi:10.6073/pasta/63c4e57f87861db3acaf80d1dec103e1), fetched and md5-pinned by
`libs/download_iron.R` (CalCOFI/workflows#82). With no cast or bottle number in the source, it
mints its own `sample` arm (170 surface pole samples, Nov 2002 – Jul 2004, keyed
`cce-lter_iron:bottle:{study_name}-{index_number}` from the source's own unique pair, not row
position) and publishes 170 `obs` rows in the env realm of one new measurement type,
`dissolved_iron` (nmol/L; the file header says "nM/L", confirmation pending, Q04).

**Held out, on purpose.** `chl_response_to_fe` (the iron-addition bioassay response) is **not**
released until the provider answers Q01 (is it a unitless treatment:control ratio, a concentration
or a code? its EML scale is `nominal`); Q01 stays `open` with priority `blocker`. `total_iron` is
not registered because the revision has no real value (170 of 170 rows are the `-999` sentinel).
Neither has a row in `measurement_type`, so neither appears in the measurements catalog.

The source's undocumented `-999` sentinel becomes NULL (Q06), and `Datetime PST` is read as a fixed
UTC−8 offset pending the provider's answer to Q02. The license is the package's own free-text
rights statement (`custom`), not a CC grant. Open provider questions: Q01, Q04 (units, detection
limit, whether the 0.05 nmol/L floor is one), Q07 (operational definition of "dissolved",
contamination control).

Re-staged 2026-10-04 from the restored source file: 170 `sample` and 170 `obs` (`dissolved_iron`,
0.05 to 8.2 nmol/L), all keyed to a cell of the new grid.

## DIC: every sample with a position carries a `grid_key`

In v2026.10.01 `sample.grid_key` was NULL on 3,255 of 3,261 `calcofi_dic` rows. The sample arm took
`grid_key` only from the matched `calcofi_bottle` cast, and 3,255 DIC samples match no cast, though
every one carries a latitude, longitude and datetime. The ingest now assigns `grid_key` from each
sample's own position (`assign_grid_key()` against the `swfsc_ichthyo` grid) and keeps a matched
cast's key where there is one: 3,262 of 3,262 resolve (0 outside the grid). Measured at the
2026-10-04 re-stage: `sample.grid_key` NULL 3,255 → 0; of the 6 samples that already had a key, 3
change with the rebuilt grid and 3 do not; `check_grid_key_assignment()` finds 0 wrong. 3 `obs` rows
of a cast-matched sample carry the cast's key and differ from their sample's.
`calcofi_phytoplankton` stays NULL by design: it is region-pooled. The `obs` and `cruise_key` changes
that go with this are in the next section.

## DIC: the values on samples that match no bottle cast are published (Ben, 2026-10-04)

Until v2026.10.01 the DIC `obs` arm joined `casts`, so a DIC sample that matches no bottle cast
published a `sample` row and no observation: 3,255 of the 3,261 minted DIC samples, about 12,700 of the
16,391 non-missing DIC / total alkalinity / CTD temperature / salinity source values. They are now
published, **wherever the source gives the sample a depth**, on the sample's own
`calcofi_dic:bottle:<md5>` key with the source's own depth, the `grid_key` of its position, and a
`cruise_key` where the SWFSC reference resolves one (below). **These values are not linked to a bottle
cast**: the source names no cast (`calcofi_dic_01`, open), so `parent_sample_key` is NULL and the
sample is its own root. The 3,708 values of a matched cast are all still published (937 / 835 / 1,028
/ 908), with one change of key: **61 of them, on six Niskins, move from their `calcofi_bottle:bottle:` key
to a minted DIC key** (555915 at 13 m: 13 values; 588517, 654186, 655848 and 657308 at 10 m: 11
each; 891715 at 51 m: 4; and one more DIC sample is minted, 3,262 in all: 7 on a matched cast,
3,255 matching none). DIC rows at station 106.7 100.0, 1984-01-19 match two casts (22605 and 22606) that tie
on date; `match_by_site_datetime()` has no tie-break, and the re-staged bottle shard resolved the tie
to cast 22605, which holds no bottle within 1 m of the DIC depth, where v2026.10.01 had 22606 (bottle
555915 at 13 m, and the five other Niskins above). The matching count (1,086 rows) is unchanged. Tie-break: calcofi4db issue to file.

`obs` (`calcofi_dic`) against v2026.10.01 at the 2026-10-04 re-stage, net of the 61 values that
change key (the totals do not depend on how the matching resolves):

| measurement_type | v2026.10.01 | net added | this release |
|------------------|------------:|----------:|-------------:|
| `dic`            |       1,028 |     3,208 |        4,236 |
| `alkalinity`     |         937 |     3,126 |        4,063 |
| `ctdtemp_its90`  |         835 |     3,174 |        4,009 |
| `salinity_pss78` |         908 |     3,173 |        4,081 |
| total            |       3,708 |    12,681 |       16,389 |

3,647 values keep their key and value, the 61 leave a cast's key and arrive on minted keys, and
12,681 are new; compared without the sample key, 0 values are removed and 12,681 added. No value,
depth or quality code changes.

The 12,681 sit on 3,254 samples. One unmatched sample has no source depth (`Depth` = -999: expocode
33RL20210116, station 080.0 090.0, 2021-01-20) and stays a `sample` row with no observations (its DIC
2007.2 and TA 2208.4 umol/kg are the 2 source values left out). Values the provider flags WOCE 3 / 4 / 9
are published with their flag as for the cast-matched ones (141 of the 12,681: alkalinity 65, dic 71,
salinity 5); `qual_ok` / `cc_qual_ok_sql()` exclude them. All 12,681 are within the declared bounds
(`dic` 0..5000, `alkalinity` 0..5000, `ctdtemp_its90` -2..40, `salinity_pss78` 0..45); depths span
0..3,542 m (`check_depth_bounds()` clean).

`cruise_key` on the 3,255 samples that match no cast: 2,920 resolved (NULL → key), 335 left NULL, from
the sample's ship (EXPOCODE NODC prefix, else `Ship_Name`) and date by `resolve_cruise_key()`; the
EXPOCODE start month is not used as the designation (`calcofi_dic_07`, open). The 335 are 8 EXPOCODEs
for which the reference holds no cruise of that ship and month (NOAA Ship Sally Ride 240 samples,
McArthur 51, Oceanus 41, David Starr Jordan 3), the same on the 2026-09-26 ichthyo export as before it. `site_key` is the source's own station on all of them.

**Limitations.** 3,218 of the 3,254 published samples carry a date on the 1st (1,926) or the 20th
(1,292) of a month, an apparent month-precision stand-in: use their year and month, not their day. The
values are not deduplicated against `calcofi_bottle`'s own `dic_rep1` / `alkalinity_rep1` (separate
measurement types, `calcofi_dic_08` / `_09`); some may be the same Niskins (not verified).

## Bottle: salinity quality codes above 9 become blank (calcofi_bottle_01)

The provider (Rasmus Swalethorp, 2026-09-18) answered that a quality code above 9 is impossible
(codes were dragged down a spreadsheet by accident) and to turn every such code into a blank. In
the source `194903-202105_Bottle.csv` that is **880 rows, all `salinity`, all cruise 2021-05-3322**
(880 distinct bottles; codes 10 to 344: 52 in 10–17, 593 in 18–253 and 235 in 254–344); no other quality column holds a code above 9. In
`obs_env` those 880 `measurement_qual` values go from the code to NULL; the salinity values and the
row count are unchanged. A blank is not a verdict on the value: `calcofi_bottle_13` (that cruise reads
24.2–27.1 PSU where its neighbours read 32.8–34.5) is still open, and `cc_qual_ok_sql()` excludes only
codes 8 and 9, so a filtered query returns the same 880 rows before and after. Measured at the 2026-10-04
re-stage: the 880 `salinity` `measurement_qual` values go from the code to NULL, and nothing else
changes: `obs` is 11,135,581 rows on both sides (11,134,701 unchanged, 880 with only the code
changed) across 26 types, `sample_measurement` (268,876 rows across 15 types) is identical, and
the stage holds no code above 9.

## Phytoplankton: repeated rows dropped (workflows#124)

Two sets of source rows carried the same species code twice in one sample, so a summed abundance
(a total, a mean) doubled while a presence count did not. The ingest now drops the second row where
the two hold **the same value**: 4,251 `phytoplankton_abundance` rows leave `obs` / `obs_bio`
(159,804 → 155,553; the 409 `region_pool` samples are unchanged).
- **Cruises 0704, 1202, 1203:** 1,496 codes x 4 regions each are duplicated (4,488 pairs); 4,198 pairs
  are identical and 4,198 rows go. 1202 and 1203 sit in both the 1996–2012 and the 2012–2018 workbook,
  and the 2007 sheet has two columns both labelled "CalCOFI 0704".
- **Code 178:** the same row twice in 53 samples (1902–2211); 53 rows go.
- **290 pairs stay.** Their two rows hold different values (288 on 0704, one each on 1202 SE and
  1203 Alley) and we cannot tell which is right until the provider answers `calcofi_phytoplankton_06`
  (Q06). They are listed, with both values and their source sheets, in
  `metadata/calcofi/phytoplankton/duplicate_pairs_differing.csv`; the ingest asserts that
  `(phyto_sample_id, species_code)` is unique outside that list. A consumer summing abundance still
  double-counts those 290 (code, sample) cells.

Measured at the 2026-10-04 re-stage: `phytoplankton_abundance` 159,804 → 155,553 rows (−4,251).
Compared as a multiset of (sample, value), the stage lacks exactly 4,251 release rows and adds
none; 65 of the 409 `region_pool` samples lose rows, and the 409 samples are unchanged in every
column.

## Phytoplankton: named codes stop falling into "not identified further"; one rule for unknown species

**53 codes with real names keyed only their functional-group class.** The ingest's WoRMS cache
(`metadata/calcofi/phytoplankton/taxon_worms.csv`) had no AphiaID for 75 of the source's 384 defined
species codes. Those fell through to the six `ds_common_name` rows in `metadata/taxon_override.csv`
and keyed their class (Bacillariophyceae, Dinophyceae, Coccolithophyceae, Dictyochophyceae). That
is right for the source's own unidentified classes ("indistinguished pennate diatoms", "pennate
sp. 6"). For 53 real names it was a failed lookup, so "Diatoms, not identified further" and its
siblings silently absorbed named taxa. Among them were both *Pseudo-nitzschia* size classes (codes
94 and 400: cells counted in 405 and 234 source samples, 1996–2022), *Calcidiscus leptoporus* (223)
and *Ditylum brightwellii* (43). The lookups failed for four reasons:

- **Source spelling slips:** *Rhisosolenia*, *brightwelli*, *obtusidiens*, *Lithodesmum*, *octanarius*, …
- **Qualifiers the name cleaner turned into an empty query:** "slim" / "robust Pseudo-nitzschia spp.".
- **Open nomenclature queried verbatim:** "Hemiaulus 1".
- **Accepted species the WoRMS name services never return:** *Calcidiscus leptoporus*
  (worms:235923) and *Rhabdosphaera clavigera* (worms:235972).

**One rule for what the source names.** `species` stays verbatim (it is the name a consumer
displays); `name_query` is what is looked up:

- **Clear spelling slips** are fixed in the query only. The species keys its accepted WoRMS record
  (16 codes).
- **An unknown species of a named genus keys that genus.** This covers "sp. 1" / "sp. a", "spp.",
  size classes, spores, "complex", "cf." determinations, a species WoRMS does not hold (*Prorocentrum
  cinctum*), and species of one genus counted together ("Ceratium kofoidii + C. boehmii"). A known
  species with a "var." / "spore" / "minute form" suffix keeps its species key.
- **The genus keyed is the accepted one.** Where WoRMS files the source's species under another
  accepted genus, the genus codes key that genus, so a hierarchy rollup agrees with the species
  items: the six "Ceratium spp." codes key *Tripos* (worms:494057), as the 19 *Ceratium* species
  already did. `species` still reads "Ceratium spp.".
- **Older rows are brought into line too.** The rule also applies to the older "cf." and combined
  rows, which keyed a species ("Chaetoceros cf. subtilis" keyed *C. subtilis*; "Actinoptychus
  adriaticus + A. vulgaris" keyed *A. adriaticus*). Those species items now fold into their genus.
- **Species of two genera counted together key their lowest common ancestor** in WoRMS's
  classification, not the class: "Dactyliosolen phuketensis + Guinardia striata" keys Rhizosoleniaceae
  (worms:149068), "indistinguished Gyrosigma spp. + Pleurosigma spp." keys Pleurosigmataceae
  (worms:149032), and "Mastogloia woodiana + pennate a" keys Bacillariophyceae (worms:148899), the
  common ancestor of a named *Mastogloia* and an unidentified pennate. `questions.csv` Q09 asks the provider.
- **Same spelling, wrong author.** Five cached rows keyed a later, unaccepted name spelled like the
  source's, not the accepted species. They now key the accepted record:
  - *Chaetoceros debilis* (codes 367 and 521): Leegaard 1920 (worms:961758) → Cleve 1894 (worms:149219).
  - *Chaetoceros peruvianus* (34): Gran 1908 (worms:961865) → Brightwell 1856 (worms:178185).
  - *Coscinodiscus perforatus* (501): Cleve & Möller 1878 (worms:962307) → Ehrenberg 1844 (worms:149272).
  - "*Rhizosolenia hebetata* f. *hebetata*" (390) had keyed *R. hebetata* (Hensen) Margalef, a
    synonym of *R. semispina*, so it merged with f. *semispina* (code 62). It now keys its own form
    (worms:163347).
- **A dinoflagellate keyed to a diatom.** "Prorocentrum compressum" (code 102) keyed worms:978142,
  a diatom variety (*Pyxidicula compressa* var. *compressa*), because WoRMS files that name
  as a synonym of a diatom. It now keys *Prorocentrum* (worms:109566), like the other "Prorocentrum
  sp." codes. Four cached ranks that said "Species" for varieties and a form were corrected.

**Result.** By the resolution order applied to the committed registries:

- 118 codes change `taxon_key`: 54 leave their class (53 for a genus or species, 1 for a family),
  56 move from a species to its genus, 1 from a species to a family, 1 from a species to the class,
  1 from the source's genus to the accepted genus (*Ceratium* → *Tripos*), and 5 move to the
  accepted record of the same name. No other code moves.
- 17 codes stay at class level: 16 unidentified classes and the one two-genus entry whose common
  ancestor is the class. The ingest allowlists them one code at a time and stops if any other
  code reaches only a class.
- Distinct worms `taxon_key`s in `dataset_taxon` go from 299 to 296 (plus 10 dataset-local keys,
  unchanged); 295 of them have observations, because code 258 (*Peridiniella catenata*,
  worms:110156) is defined in the source and has no row.
- **`obs` has one row per source measurement**: 155,553 after the repeated rows above (159,804
  before). Only `taxon_key` moves, on 48,633 rows (the 118 codes; 5,925 of them with cells
  counted); the stage is consistent with that, though the moved rows cannot be separated by value
  from the 4,251 dropped.
- **Consumers must sum.** Several codes now share one `taxon_key` within the same sample (30
  keys do: *Oxytoxum* 10 codes, Bacillariophyceae 9, *Dinophysis* 8, *Nitzschia* 8,
  *Prorocentrum* 8, *Chaetoceros* 7, *Protoperidinium* 6, *Tripos* 6). A consumer that counts
  rows per taxon rather than summing `value` per sample double-counts. `obs.obs_id` stays unique,
  so no gate fails.
- The release's `dataset_taxon.ds_scientific_name` still holds the WoRMS name, not the source's own
  spelling; the verbatim name is in the ingest's `taxon_worms.csv` (`species`).

**Two phytoplankton common names.** WoRMS, GBIF, ITIS and NCBI Taxonomy were checked for every
phytoplankton taxon. Beyond the classes, only two species have an English name, and both are WoRMS's
single English vernacular: *Noctiluca scintillans* "sea sparkle" (worms:109921) and *Pyrocystis
fusiformis* "ocean night light" (worms:110328). They are added to `metadata/taxon_common.csv`.

## Euphausiids: 40 tows of February 1982 have no `cruise_key`, because the ichthyoplankton reference no longer holds cruise 198202JD

`cce-lter_euphausiids` resolves its cruise keys against the cruise reference that `swfsc_ichthyo`
supplies. SWFSC moved cruise 198202JD (`1982-02-31JD`) back to its staging schema (see "Ichthyoplankton:
cruises 198202JD and 198212JD leave"), the 2026-09-26 export holds no row for it, and **40
`cce-lter_euphausiids` `tow` samples of February 1982 that carried `1982-02-31JD` now have no
`cruise_key`** (NULL `cruise_key` on the dataset 420 → 460). The cruise took place: the tows' values,
positions and dates are unchanged, and the dataset's 100,505 `obs` rows are identical to
v2026.10.01's. Apart from `grid_key` (1,954 rows, see the grid section), these 40 keys are the only
change to the dataset's `sample`. The release ratchet on NULL `cruise_key` for this dataset is
raised by those 40 in `release_database.qmd` and returns to 420 when SWFSC restores the cruise row
(`swfsc_ichthyo` Q23, which asks whether the Cruise table can keep a row for a cruise whose
ichthyoplankton data are staged).

**Consumers:** a join of `cce-lter_euphausiids` to `cruise` on `cruise_key` loses these 40 tows.

## `chl_fluor` floors at −1 µg/L, so the 102 near-zero readings of `calcofi_mets` stay published

`chl_fluor` is shared with `calcofi_mets`, so a bound declared for it applies there too. It now
declares `valid_min = -1` µg/L, the floor `calcofi_bottle` declares for chlorophyll-a. A floor of 0
would have removed 102 calibrated-fluorescence values from `calcofi_mets` (minimum −0.112, median
−0.03 µg/L): they are real near-zero readings, not sentinels. Measured at the 2026-10-04 re-stage:
with the floor at −1 the 102 negative `chl_fluor` readings (−0.112 to −0.00025) are published, and
`calcofi_mets` `obs` (511,395 rows) and `obs_mets_full` (19,926,523 rows) are identical to
v2026.10.01's.

## `sample` and `sample_root` carry `hex7`, so a per-sample value can be drawn in hexagons

A value held per sampling event in `sample_measurement` (a cast's mixed-layer depth, a net's volume
filtered) had no H3 cell: the cell lived only on observations (`obs_bio.hex7`, `obs_env.hex7`), and a
per-sample value has no observation row to borrow one from. The Explorer's Hexagons lens could not
draw the seven per-cast `calcofi_ctd-derived` types for that reason.

- **`sample.hex7` and `sample_root.hex7` (new column, `UBIGINT`, last on each table).** The H3 cell
  at resolution 7 of the event's own position, `NULL` where the position is missing or not finite.
  `sample_root.hex7` is its root's `sample.hex7`, copied. The change touches no other column: on a
  dry run over v2026.10.01 every other value of both tables is unchanged, row for row.
- **One definition with the observations.** `hex7` is the resolution-7 **parent of the
  resolution-10 cell** of the position, built from the same SQL as `obs.hex_id` and
  `obs_bio.hex7` / `obs_env.hex7`. It is not the resolution-7 cell the position falls in: H3 cells
  do not nest exactly, and the two differ for 101,770 of 1,463,329 positioned samples (7.0 %).
- **By how much** (dry run on v2026.10.01): 1,463,329 of 1,469,239 `sample` rows and 415,628 of
  421,538 `sample_root` rows get a cell. The rest have no place: 5,761 samples with no position
  (`calcofi_mets` 4,039, `swfsc_cufes` 1,563, `cce-lter_zoodb` 155, `cdfw_dungeness-crab` 4) and 149
  `calcofi_mets` samples holding one coordinate without the other. Of the 652,879
  `sample_measurement` values, 652,871 now reach a hexagon through `sample`; through `sample_root`
  alone 332,152 do, because 320,719 values sit on non-root samples (ichthyoplankton nets, crab
  subsamples). `sample` grows 25.9 → 27.7 MB (+6.7 %), `sample_root` 10.5 → 11.5 MB (+9.0 %).
- **A sample's cell is not always its observations' cell, and that is correct.** `sample` holds one
  position per event; a CTD observation holds its own scan's position, and a DIC draw its own. Where
  the ship drifts across a cell edge during a cast, some scans are in the neighbouring hexagon:
  1,012,956 of 33,139,449 observations (3.1 %), on 925 of 9,674 `calcofi_ctd-cast` casts, 893 of the
  9,275 casts with `calcofi_ctd-derived` profiles and 235 of 789 `calcofi_dic` samples. None of the
  other 13 datasets differs, and no observation that sits at exactly its sample's position
  (17,341,531 of them) is in another cell.
- **Gate.** `check_sample_hex7()` (`release_database.qmd`, chunk `browser_objects`) fails the
  release unless a cell is present exactly where the position is finite, is at resolution 7, is
  equal on `sample` and `sample_root` for every root, and equals the cell of every observation at
  the same position. Observations in another cell than their sample are reported. Four
  `test_release.qmd` contract rows assert the same on the published objects.

**Consumers:** additive, nothing to change. To place a per-sample value, join `sample_measurement`
to `sample` on `sample_key` and read `hex7` (`sample_root` reaches root samples only). Coarser
hexagons are `calcofi4db::h3_parent_sql(hex7, res)`, plain bit arithmetic that needs no extension.
Join an observation to its sample on `sample_key`, never on the cell.

## Correction: the `obs` objects still ship; #92 tracks their removal

The v2026.09.10 notes below say its cut was the last to ship the `obs` table's objects and that
"the next release drops the `obs` objects and the twin". That did not happen: v2026.10.01 still
exported the 16 `obs` partition objects and `obs.parquet`, and **this release does too**. They go
only when every reader has moved to `obs_bio` + `obs_env` or the `obs` catalog view
(issue [#92](https://github.com/CalCOFI/workflows/issues/92), open; seven readers break with no
change). Until the release that drops them says so here, read `obs_bio` / `obs_env` or the view,
not the table's objects.

## calcofi.io measurement pages: face, why and method rows for the keys that had none

The landing site draws each `/measurements/` page from `measurements.json`, which carries the five
face registries (`metadata/measurement_{face,why,method,chem,scale}.csv`). In v2026.10.01 three
published keys had no face (`oxygen_ml_l_ave_cruise_corr`, `sigma_theta_ave`, `spiciness0`), four no
why (those and `uws_flow`) and three no method. They now have rows, so their pages publish all three
sections: `oxygen_ml_l_ave_cruise_corr` reuses the dissolved-oxygen rows (face, chemistry, why),
`sigma_theta_ave` stands in for `sigma_theta`, and `spiciness0` and `uws_flow` get their own why rows.
Rows are also written for the per-cast mixed-layer-depth and chlorophyll types of
`calcofi_ctd-derived` (`mld_sigma_theta_002`, `mld_sigma_theta_0125`, `mld_temperature_02`, `chl_max`,
`chl_max_depth`, `chl_integrated`, `chl_integrated_depth`; the headline mixed-layer depth states the
provider's 0.02 kg m⁻³ from 10 m criterion, and the retired `mld_sigma_theta_003` has none). Because the
catalog now lists per-cast types (the CTD derived products section above), these keys get a `/measurements/` page that says each is
one value per cast. Rows for the eDNA types (`edna_presence`, `edna_reads_*`) and `group_size` /
`acoustic_presence` are written too, but those are `obs_bio` keys, which the catalog does not list, so
they render nowhere yet. No data changes.

# v2026.10.01

## CTD: the corrected 2607 file, provider flags on every series, cruise-corrected oxygen

**Five recent cruises regain their offshore stations.** The first 20-2607SH_CTDPrelim.zip wrote station numbers
of 100 and above with three digits, so 100/110/120 read as 000/010/020. The distance filter then
dropped every such cast as a position error: in v2026.09.11, 2026-07-3322 has 122 casts instead of
144, and lines 80, 83.3, 86.7, 90 and 93.3 stop at station 90. The provider fixed the file on
2026-09-14 (Kelsey Vogel). Only `Sta` and `Sta_ID` differ between the two files, not a single
measured value, so this release adds those 22 casts back: 11,372 rows per series, and no value
changes on any other cruise. The same truncation is in the still-current preliminary files for
**2507SR, 2511SR, 2601RL and 2604SH**, which the provider has not re-issued. The ingest repairs a
station to station + 100 only where the cast's own GPS position confirms it: within 10 km of
station + 100 and farther than that from the station as written. Applied to the old 2607 file,
that rule reproduces the provider's correction on all 56,993 rows. Every repaired cast is listed
in the ingest's report, and questions.csv Q39 asks for re-issued files. The ingest also **fails the
render** if any dropped cast still carries the signature, so a truncation cannot drop stations
quietly again. A zip
re-published under the same name also invalidates the ingest's fingerprint, its checkpoint and its
extraction now; before this, the corrected file would have read as "inputs unchanged"
(CalCOFI/workflows#104).

**Every CTD series carries the provider's own flag.** The CTD team's 2026 processing software writes
a quality code for each corrected, averaged and derived series (`SaltAve_CorrQ`, `OxAve_StaCorrQ`,
`EstChl_StaCorrQ`, `EstNO3_CruiseCorrQ`, `BATQ`, `PoT1Q`, `DynHtQ`, … 27 columns, first in the
corrected 2607 file). Each series' `measurement_qual` now comes from that column, falling back to
the sensor flag it inherited before for a file in the legacy layout, so no flag on a legacy cruise
moves. The two-sensor averages are still rebuilt by Rasmus Swalethorp's flag rule
(`combine_sensor_pair_sql()`); the provider's flag on its own average rides on ours, and a
cross-check table compares the two averages per file layout for the CTD team (#105).

**2607 casts 1–6: the faulty secondary temperature is flagged.** The provider's cruise notes say the
secondary temperature sensor was faulty on casts 1–6. It reads a median 11 °C from the primary, up to
42 °C, and nothing flagged it, so 1,775 of those casts' `temperature_ave` values averaged it in (up to
11.3 °C off). A new committed registry, `metadata/calcofi/ctd-cast/flag_overrides.csv` (one row per
cruise, cast range, direction and series, each with a reason, a source and a question), flags that
sensor 9 on those casts, together with every series the provider derives from it (secondary
salinity, sigma-theta, potential temperature and oxygen). It is applied after the provider's flags
and before any average, so `temperature_ave` there is the primary sensor alone; the ingest asserts
it. This is provisional until the CTD team flags at source (questions.csv Q37).

**`oxygen_ml_l_ave_cruise_corr`**, the cruise-corrected DO average, is new. It is built from
`Ox1_CruiseCorr` / `Ox2_CruiseCorr` by the same flag rule; the source ships no average of that
pair. It is canonical (in `obs` via `ctd_thin`) and bounded 0–15 ml/L like its station-corrected
sibling (#106).
## A new dataset: `calcofi_ctd-derived`, hydrographic products computed from the CTD casts

Rasmus Swalethorp asked for values derived from the CTD profiles beside the measured series,
to show how much upwelling, productivity and California Undercurrent there is on each cruise
(CalCOFI/workflows#98). `ingest_calcofi_ctd-derived.qmd` computes them from the full-resolution
1 m bins of `calcofi_ctd-cast` after the provider's 8/9 flags are dropped, with one tested
calcofi4db (≥ 4.16.0) function per rule. It publishes:
- **`obs`** (so `obs_env` and the `climatology`): `spiciness0` (TEOS-10 spice at 0 dbar) and
  `sigma_theta_ave` (the sensor pair combined by its flags), at the depths ctd-cast publishes;
- **`sample_measurement`**, on the ctd-cast cast:
  - mixed-layer depth by three criteria (`mld_sigma_theta_003`, `mld_sigma_theta_0125`,
    `mld_temperature_02`);
  - `chl_max_depth` / `chl_max`;
  - `chl_integrated` (0–200 m) / `chl_integrated_depth`;
- **`ctd_geostrophic`**, a new table: relative geostrophic velocity between adjacent stations of
  each line, referenced to 500 dbar, in 10 dbar bins (no anomaly: relative flow).

`preliminary_without_bottle` casts get only `mld_temperature_02`, since nothing salinity-based
applies. The defaults (10 m / Δσθ 0.03, 5 m median, 0–200 m, p_ref 500, 10 km minimum spacing,
down cast) are provisional until Rasmus answers the dataset's questions Q01–Q05. The dataset emits
no `sample`: every row keys to the ctd-cast cast, declared in `relationships_cross.csv`.

## Dataset metadata: the 16 CalOOS-sheet proposals reviewed into the record (#79, #96)

Each `dataset_meta.yml` proposal imported from the CalOOS sheet on 2026-09-05 was reviewed field by
field against its dataset (Betty Huang). What was accurate was merged, what wasn't was rejected
with a reason, and what was uncertain became a `proposed` question for the provider. The new
fields are abstracts, creators, associated parties, contacts, keywords, QC statements and
maintenance, which flow into every dataset page, citation and EML document.
- **DIC:** creators are now the seven authors of its NCEI citation, in order. The two PIs stay in
  `pi_names`.
- **Dungeness crab:** its data source is CDFW's CNRA Open Data page (Christy Juhasz, 2026-09-14).
- **`sio/pic-zooplankton`:** the proposal is rejected; it described the pending biovolume table
  (Q01).
- The proposal files are removed now that they are reviewed.

## Why each measurement matters: one cited pick, the alternatives beside it

`metadata/measurement_why.csv` now carries, for every measurement key with a face, one authored
rank-1 sentence about the health of the ocean or the California Current, each tied to a citation
whose DOI resolves, plus the alternatives a reader can open instead: a second authored line, the
GOOS Essential Ocean Variable's scientific question quoted verbatim from its specification sheet,
the Wikipedia article the page leads from, and calcofi.org's own words where a methods page states
why. The why covers the concept, not the key, so the fifteen oxygen keys share one pick and a
stand-in inherits the pick of the face it borrows, with its own reason ranked beneath it. The
BibTeX entries live in `../docs/refs/refs.bib`.

## `measurements.json` is schema 1.1: an anomaly per depth band, the face registries, `n_flagged`

The measurements catalog record gains three things, all additive — a 1.0 reader sees the record it
always saw. **`anomaly`**: for every key the release's `climatology` covers, the yearly departure
from that baseline in each depth band it is measured in (`obs_env` joined to `climatology` on
dataset_key, measurement_type, `site_key`, calendar month and 10 m bin), with a 1984–2021
least-squares trend per decade, the band's extremes, one symmetric `ymax` shared by the key's bands
and the bands that hold values but reach no baseline listed under `deeper[]` rather than dropped.
The mean is taken per cruise and then over cruises, and a year of fewer than two cruises stays in
the series but never steers a trend, an extreme or the scale. A unified key merges its series before
averaging, each series against the normal of its own `measurement_type`. **The five face
registries** `metadata/measurement_{face,chem,method,scale,why}.csv` ride on the key when they carry
a row for it; a `kind = computed` scale mark is recomputed at build from its own `how` (TEOS-10's
`gsw`) and never read as a typed number, and one this package cannot evaluate says so
(`computed_at_build: false`). **`n_flagged`** (`n_values − qual_ok_n`) is now on every series and
every key, and `observed{}` — the range a page quotes — is computed inside the declared bounds
**and** inside `qual_ok`: a provider's quality flag outranks a physical bound, so a flagged extreme
that happens to be inside the bounds is no longer advertised as the observed maximum. Measured on
v2026.09.11: 89 keys, 71 with an anomaly over 362 bands with a normal and 164 deeper bands named,
48,427 values that a provider flag keeps out of `observed{}`; the record grows 189 KB → 551 KB.

## The climatology goes to the bottom, not to 500 m

`build_climatology()`'s `depth_max_m` defaulted to 500 m — the depth the Explorer's Sections lens
draws to — and the cap travelled well beyond that lens: on v2026.09.10, 117,302 temperature,
105,689 salinity, 81,423 oxygen and 26,076 nitrate values below 500 m had no normal to depart from,
so no product could show a deep anomaly at all. The default is now no depth ceiling: the ≥ 5-cruise
rule the release already passes is the only rule that decides whether a cell is a baseline, and it
stops the table where the data thins. Measured on v2026.09.10 at `min_cruises = 5`: 714,882 →
734,410 rows (+19,528, +2.7 %), deepest bin 500 → 720 m, 8.98 → 9.27 MB of parquet. The change is
additive: no cell at or above 500 m is added, lost, or changed (the Explorer's own
`section_clim.sql` returns the identical 21,306 cells above 500 m and 533 new ones at 510–720 m),
so every existing anomaly reads exactly as before.

## Picoplankton counts move to Biology, with a taxon on every row

The CCE-LTER flow-cytometry counts are observations of organisms, so they are now `obs_bio`
rather than `obs_env` (measurement-faces plan D9; Ben, 2026-09-12). All 60,802 rows carry one
`measurement_type`, `picoplankton_abundance` (cells per ml), and the population counted moves
into `obs.taxon_key`: `worms:160572` *Synechococcus* (16,002 rows, 2004–2023) and
`worms:345515` *Prochlorococcus* (12,789), which therefore get species pages at
`/species/worms-160572/` and `/species/worms-345515/`. The flow cytometer's other two
populations are operational, not taxonomic — a size fraction and a trophic fraction — so they
keep their identity in a declared dataset-local key
(`cce-lter_picoplankton-bacteria:picoeukaryotes`, 16,009 rows; `…:het_bacteria`, 16,002), the
same mechanism ZooScan's eggs / multiples / nauplii / others use, and both are declared in
`check_taxon_ids()`'s allowlist.

Consequence for consumers: the four measurement keys `synechococcus`, `prochlorococcus`,
`picoeukaryotes` and `het_bacteria` **leave the measurements catalog** — 89 keys / 94 series on
v2026.09.11 become 85 / 90 — and `obs_env` loses those 60,802 rows (29,838,093 → 29,777,291).
Their `metadata/measurement_type.csv` rows are **not deleted**: a registry row is statused, never
removed, and they remain the vocabulary of the dataset's own
`picoplankton_bacteria_measurement` table, which is still served as a compat view carrying the
source's four column names.

# v2026.09.11

## CTD averages rebuilt from their sensors by the provider's flags

The CTD's canonical temperature, salinity and oxygen are the average of a sensor pair, and the
files ship that average pre-computed. It is no longer used where a sensor exists: the ingest
rebuilds every average (`temperature_ave`, `salinity_ave_corr`, `oxygen_ml_l_ave_sta_corr`,
`oxygen_umol_kg_ave_sta_corr`) with the rule Rasmus Swalethorp set on 2026-09-09
(`calcofi4db::combine_sensor_pair()`): a sensor flagged **8** (questionable) or **9** (bad) is
left out, a **1**/**2** selects the primary/secondary, otherwise the mean, one sensor alone when the
other is missing. The CTD team's accepted flags are applied to the sensors first. Until now the
averages were repaired by physical bounds alone, which let a flagged sensor into the mean whenever
its value was possible (1,425 temperature and 6,001 salinity averages in v2026.09.10) and could not
see failures with no flag at all: on 1998-07-32NM and 2024-01-33UD `SaltAve_Corr` was exactly half
of sensor 1 (≈ 17 PSU down to 1,041 m) and `TempAve` wrong by up to 10 °C, and on 17 casts of
2003-04-31JD `TempAve` read 35–40 °C at 1–2 m beside a sensor reading 12–14 °C.

Predicted against v2026.09.10 (dry run, 2026-09-11; the ingest's own counts replace these): temperature
34,923 averages changed, 238 filled, 1,434 removed (both sensors flagged); salinity 39,276 / 811 / 1,141;
oxygen (ml/L) 2,656,233 changed — where the second corrected sensor is empty the file's average differed
from sensor 1 by 0.1–0.4 ml/L — 1,135,319 filled, 5,866 removed; oxygen (µmol/kg) 4,274 changed and
3,529,141 filled where the file shipped no average. The corrected sensor series (`salinity_{1,2}_corr`,
`oxygen_*_{sta,cruise}_corr`, `est_*`) now carry their sensor's flag in `measurement_qual`, so a consumer
can apply the same rule; the per-sensor µmol/kg corrected oxygens gain the 0–700 bound, removing about
1,400 values up to 6.4 × 10¹⁰ from `obs_ctd_full`. What remains is single-sensor faults with no flag
(one 2007-11-32NM cast's only corrected salinity sensor reads ≈ 19 PSU from 61 to 509 m; a 36.2 °C bin
at 516 m on 9401_002d) — the CTD team's to flag.

## Bottle: nitrate, chlorophyll-a and phaeopigment bounds; two corrupt salinities removed

`nitrate` declares −1…60 µmol/L, which removes six values of 66–95 µmol/L on 1976-02-31AX that
sit beside 0.6–0.97 µmol/L phosphate in oxygenated water (a seventh, 56.0, is inside the real deep
tail that runs to 52 and stays until question `calcofi_bottle_14` is answered);
`chlorophyll_a` and `phaeopigment` declare floors of −1 and −5 and no ceiling. A bottle whose
temperature is impossible now loses its salinity too: the 9.50 and 21.06 PSU beside the 99.00 °C
and 56.87 °C bottles of 2020-07-33P4 (station 93.3/30), whose temperatures were already removed.

## Registry: `ammonia` is ammonium, and the underway series have categories

`ammonia` (the QC'd bottle series, source column `NH3uM`) carries NERC P01 `AMONZZXX`, the concept
its own pre-QC twin `r_ammonium` already carried, and its description now says ammonium — the
Berthelot method measures ammonium. The 52 `calcofi_mets` measurement types gain a `category`
(Meteorology & Sea State, Physical Oceanography, Productivity & Pigments or Carbonate System), so
their measurement pages stop reading "Measurement ·" with no category.

## `taxa.json` 1.1: `n_present` beside `n_obs`

`taxa.json` 1.1 adds `n_present` beside `n_obs`; `n_obs` counts rows, and CUFES, phytoplankton,
phyllosoma, crab and zoodb rows include zero counts, so the species pages will say *observations*
for `n_present` and *records* for `n_obs`.

# v2026.09.10

## The `obs` objects ship for the last time

v2026.09.06 marked the `obs` table `deprecated`, `replaced_by: [obs_bio, obs_env]`, `removed_in:
next`, and this release still exports its 16 partition objects and the single-file `obs.parquet`
twin (401 MB per release beside the pair's 342 MB) because nothing in the notebook acted on the
mark. That is deliberate for this cut and final: **the next release drops the `obs` objects and the
twin.** `obs` stays as the catalog view over `obs_bio` + `obs_env` (`views.obs`), so
`cc_get_db()` (R and Python) and db-query's `__TBL:obs__` keep answering; a reader that resolves the
`obs` *table's* objects by hand — `cc_release_sources(catalog, "obs")`, the `single_file` twin,
`ducklake/releases/{v}/parquet/obs/` — must move to the pair or the view before then. The list of
those readers and their fixes is `.claude/plans/2026-09-10 plan_todo — drop the obs objects.md`.
The hive partitioning of `obs_env` by `measurement_type` stays: every browser reader takes the
object list from `catalog.json`, never a glob, and one variable is one ≤ 10 MB object.

## The baseline needs five cruises, and the corrected per-sensor CTD series reach `obs`

Rasmus Swalethorp's review of the transect plotter (2026-09-09) settles two things the release carries:

- **`climatology` keeps a cell only where ≥ 5 distinct cruises contribute** (was 3). Measured on
  v2026.09.06: 577,113 of 768,880 cells survive (75 %; 87 % of the CTD temperature cells, the losses
  concentrated in the thinly sampled offshore and pre-2004 inshore stations). `clim_n` and
  `n_cruises` stay on every row, so a consumer can show how many observations and cruises made the
  baseline it subtracts. The `calcofi_mets` cells (156, none ≥ 5) drop out entirely.
- **Ten CTD measurement types become canonical** and so reach `ctd_thin` → `obs` / `obs_env` (one
  hive object each): `salinity_1_corr`, `salinity_2_corr`, `oxygen_ml_l_{1,2}_sta_corr`,
  `oxygen_ml_l_{1,2}_cruise_corr`, `est_chlorophyll_a_{sta,cruise}_corr`,
  `est_nitrate_{sta,cruise}_corr`. Until now only the file's own averages (`salinity_ave_corr`,
  `oxygen_ml_l_ave_sta_corr`) and the uncorrected sensors were published, so no consumer could apply
  the rule Rasmus asked for — the mean of the two corrected sensors, one alone when the other is
  flagged 8/9, honouring the 1/2 sensor-choice flags — nor offer chlorophyll or nitrate from the
  bottle-fitted sensor estimates, nor choose between the station- and cruise-corrected fits. The
  thinned depth set is unchanged (it is derived from the temperature / average-salinity profiles),
  so these add rows at the depths already kept. Each keeps its own `measurement_qual`. None carries a
  `variable`, so the Explorer's pooled variables do not double-count a sensor beside its average.
  Sensor-only preliminary cruises stay temperature-only in the plotter (Rasmus: an uncalibrated or
  drifting sensor reads badly in an anomaly).

**Consumers:** `climatology` has fewer rows (a cell absent is an anomaly left blank, never 0);
`obs_env` gains ten `measurement_type` partitions; `metadata/measurement_type.csv` flags them
`is_canonical` and declares the oxygen ranges. `calcofi4db::combine_sensor_pair()` is the tested
form of the sensor rule for any consumer.

## The climatology and the sections key on the station, not the grid cell

`grid_key` is a point-in-polygon into the 218 grid cells, and the inshore cells of the core lines
are ~2,350 km² boxes holding 2–4 real stations, all occupied every cruise since 2004 (`st30-ln90` =
90.30 · 90.28 · 90.27.7 · 88.5/30.1, 3.7 CTD occupations per cruise; `st35-ln86.7` 3.2;
`st40-ln83.3` 2.9; `st25-ln93.3` 2.7). `climatology` was grained on the cell, so the inshore baseline
blended stations 15–30 km apart where the gradient is steepest; ctd-transects drew one of them
(1,595 of 9,637 CTD occupations, 16.6 %, never drew — 26 % on line 90 since 2004) and the
Explorer's Sections lens averaged them. Three products, three answers within 30 km of the coast.

Now (calcofi4db 4.8.0): `climatology` is grained on **`site_key`** (the real station, read from
`sample`), with `grid_key` kept on the row as the station's modal cell (709 of 9,705 stations
straddle a cell edge across their occupations); its primary key and its export sort key follow.
`site_key` itself has one spelling — `printf('%05.1f %05.1f', line, station)` — applied to every
ingest's sample arm by `append_sample()` and gated at release by `check_site_key_format()`:
v2026.09.06 shipped 28 CTD casts carrying the source's own `Sta_ID` forms (`93.3    26.4`,
`0093. 060.0`, `090.0 27.76`, `88.50 030.1`) beside the canonical form.

**Consumers:** `climatology` gains `site_key` (first after `dataset_key`) and keeps every other
column; a cell-level reader pools rows by `grid_key` weighted by `clim_n` (exactly the old value).
ctd-transects (PR `site-key`), the Explorer's Sections lens (PR `site-key`) and
`calcofi4r::cc_climatology()` (1.23.0) key on the station; inshore anomalies move by up to ~1 °C at
the surface. The 28 CTD `site_key` values change spelling (same station). Nothing else changes.

## Reference layers in `spatial_layers.json`

The boundary-layer sidecar gains three registry rows with `role = reference` (calcofi4db 4.8.0,
plan 2026-09-09): `osm_land` (the OpenStreetMap land polygons the Explorer draws over the sea floor
and the data, `_spatial/osm_land.pmtiles`), `gebco_gazetteer` (219 undersea feature names from the
IHO-IOC GEBCO Gazetteer, a `label` layer) and `esri_ocean_reference` (a `raster` row). Every layer
now carries `role`, `source_type` and `source_url`; a reference row's `n_features` / `bbox` come
from `reference_layers.json`, it has no names and no memberships, and it is not in the `spatial`
table — nothing else in the release changes.

## Every released key is declared, and every declared key is measured

The release has always declared its keys in `relationships.json` and drawn them in the ERD, but
it gated only a few: the core primary keys (`check_core_pk_unique()`, since v2026.08.25's 4,855
duplicate `sample_key`s) and the `cruise_key` edges (`check_cruise_key_integrity()`). The other
~50 declared foreign keys were true by construction and never measured, twelve of the 23 released
tables declared no primary key at all (`obs_bio`, `obs_env`, `sample_root`, `sample_spatial`,
`climatology`, `spatial`, `spatial_attribute`, `dataset`, `lookup`, `taxon_group`, the two
supplementals), and 28 of the 88 foreign-key rows named thirteen per-dataset tables the release
retired in 2026-07 (`casts`, `ctd_cast`, `zooplankton_tow`, …).

Now (calcofi4db 4.7.0): every released table declares a primary key — each measured unique on
v2026.09.06 before being declared — `relationships.json` carries only edges whose both ends ship
(the ingest-only rows stay in `relationships_all.csv` as `released = FALSE`), and a new
`integrity.json` sidecar beside `catalog.json` records, per key, rows / distinct / duplicates /
NULLs and rows / NULL / orphans, with `ok` overall. A duplicate or NULL primary key or any
foreign-key orphan stops the release (`release_database.qmd` `relationship_integrity`, after every
released table exists), and `test_release.qmd` refuses to promote a release without an all-ok
`integrity.json`. A NULL foreign key is a nullable edge (an env row's `taxon_key`, an ungridded
sample's `grid_key`), not an orphan. `metadata/release_tables.csv` describes `sample_root` and
`sample_spatial` at last (both were absent from `metadata.json`, so the schema browser could not
list them) and drops the retired `obs_freq` row.

Thirteen edges the release always had but never declared are declared now, each measured at 0
orphans first (`spatial_attribute` → `spatial`, `cruise` → `ship`, the supplementals' `cruise_key` /
`grid_key` / `dataset_key` / `measurement_type`, `sample_root`'s three, `sample_spatial.root_id`,
`obs_attribute.dataset_key`). One is deliberately **not**: `obs_mets_full.sample_key` → `sample`
resolves for 73,607 of its 2,168,850 distinct keys — `sample` holds the 77,795 underway events the
METS headline series keys to, while the full-resolution table mints one key per record that
never reaches `sample`. Declaring it would fail the release on 18,990,343 orphans; leaving it
undeclared hides a real gap, so it is recorded here and as a workflows issue for the METS ingest
until the supplemental's events either join `sample` or carry a documented per-record key.

**Consumers:** `relationships.json` lists fewer, truer edges (the 60 with both ends released, deduplicated, plus the thirteen above) and a primary key for every table; `integrity.json` is new and optional to read;
`metadata.json` gains `sample_root` and `sample_spatial`. Nothing in the parquet changes.

## A publisher re-run over a frozen release costs a hash comparison, not a rebuild

The four generic publishers now check before they build or upload, so they can sit in the
regular `targets` run without regenerating identical outputs (2026-09-06):

- `publish_to-netcdf.qmd`: a file whose `db_release` attribute names this release and that the
  published manifest already lists is returned, not rebuilt; `cc_netcdf_plan()` recognises a
  version already published with these bytes and `cc_netcdf_publish()` then writes nothing —
  before, every render rebuilt every file (the CTD supplemental is an hour and 3.6 GB) and
  re-wrote `manifests.json` with a new `generated_utc`.
- `publish_to-erddap.qmd`: the config header carries the release date, not the render date, so
  an unchanged config is unchanged; only datasets whose definition changed (or are new) are
  flagged for reload, where every one of 34 was flagged each run.
- `publish_to-obis.qmd`: an archive already built for this release is reused; the zip itself is
  now byte-stable (members stamped with the release date, calcofi4db 4.6.2) and the manifest's
  `generated_utc` moves only when the content hash does.
- `publish_to-edi.qmd`: a package already built for this release is reused; the export pins
  DuckDB's insertion order so the hashed CSVs are a function of the release objects.
- Every upload goes through `put_gcs_file(skip_unchanged = TRUE)` (calcofi4db 4.6.1): an object
  with the same MD5 is not sent again.

## Portal bundles are staged where a reviewer can see them

`publish_to-obis.qmd` and `publish_to-edi.qmd` (both first run against v2026.09.06) now copy what
they build to the public bucket at a deterministic address before any deposit —
`gs://calcofi-db/publish/dwca/{dataset_key}/{dataset_key}_{version}.zip` (+ manifest) and
`gs://calcofi-db/publish/edi/{dataset_key}/{dataset_key}_{version}/` — so a provider, and the
dataset page (*Archives & portals*, "built, not deposited"), can inspect a bundle before it goes to
the IPT or PASTA. The deposit itself stays a deliberate act (Decision 21; `CALCOFI_PUBLISH_EDI`).

## Dataset colours are re-spread so every dataset reads apart

The sixteen `dataset.color` values (each `ingest_*.qmd` front matter `dataset_meta.color`, carried by the `dataset` table
and `datasets.json`) were chosen one at a time as pastel tints. Measured on 2026-09-09 with a palette validator over all
pairs: the two closest biology datasets were ΔE 4.3 apart for normal vision and 1 under deuteranopia, fifteen sat
above the lightness band and thirteen under 3 : 1 on white. They are now one set found by search over OKLCH inside the
band the light and dark themes share (L 0.48–0.665, chroma ≥ 0.106), maximising the worst within-realm pair — biology
13.6 normal / 7 CVD, environment 14.7 / 8 — then the worst cross-realm pair (7.9), then assigned so that the
datasets that appear together (cufes and ichthyo, ZooDB and ZooScan, bottle and CTD …) are far apart; every colour is
≥ 3 : 1 on white and on navy. A dataset's name still travels beside its dot everywhere: twelve colours in one band cannot
all clear the validator's normal-vision floor (a packing bound), so colour stays a secondary cue by design.

**Consumers:** the landing page, the Explorer, db-viz-station and the docs read the release's colour and follow on
their next build; screenshots change; nothing is keyed on a hex.

| dataset | realm | today | revised | L · C · h (OKLCH) |
|---|---|---|---|---|
| `calcofi_bottle` | env | `#4dabf7` | `#718fdd` | 0.66 · 0.12 · 267° |
| `calcofi_ctd-cast` | env | `#3bc9db` | `#10a74a` | 0.64 · 0.18 · 149° |
| `calcofi_dic` | env | `#63e6be` | `#cf2407` | 0.55 · 0.21 · 32° |
| `calcofi_mets` | env | `#74c0fc` | `#5c5dad` | 0.52 · 0.12 · 281° |
| `calcofi_phytoplankton` | bio | `#12b886` | `#0b7454` | 0.50 · 0.10 · 165° |
| `cce-lter_picoplankton-bacteria` | bio | `#94d82d` | `#1f88cc` | 0.60 · 0.14 · 244° |
| `calcofi_phyllosoma` | bio | `#f783ac` | `#8c4f8e` | 0.52 · 0.12 · 326° |
| `cce-lter_zoodb` | bio | `#38d9a9` | `#17a490` | 0.65 · 0.11 · 180° |
| `cce-lter_zooscan` | bio | `#a9e34b` | `#885e08` | 0.51 · 0.10 · 77° |
| `cdfw_dungeness-crab` | bio | `#f76707` | `#f028c9` | 0.66 · 0.27 · 338° |
| `sio_pic-zooplankton` | bio | `#69db7c` | `#1551fd` | 0.53 · 0.26 · 264° |
| `cce-lter_euphausiids` | bio | `#b197fc` | `#9876fa` | 0.66 · 0.19 · 292° |
| `swfsc_cufes` | bio | `#ffd43b` | `#af8a11` | 0.65 · 0.13 · 89° |
| `swfsc_ichthyo` | bio | `#ffa94d` | `#d3115d` | 0.56 · 0.22 · 8° |
| `sio_mesopelagic-fish` | bio | `#5c7cfa` | `#a809d1` | 0.54 · 0.26 · 317° |
| `farallon_bird-mammal` | bio | `#ff8787` | `#d86d6f` | 0.66 · 0.13 · 20° |

## Every observed taxon has a record: `taxa.json`, the species catalog

The release has shipped the `taxon` table since v2026.07 and counted it on calcofi.io as "2,614
taxa". That is the size of a lookup table, not a number of organisms: 1,108 of its rows have no
observation at all — 904 are lineage ancestors (Biota, Animalia, Chordata …) and 204 are entries in
a dataset's vocabulary the sampling never met. The observed count on v2026.09.06 is **1,506**, and
**1,008** of those are identified to species; the remaining 498 stopped at genus, family, order or
class (*Sebastes* 18,187 rows, "Unidentified teleost" 72,797). Nothing published the lineage, the
per-year counts or the crosswalk, so no page could say which species a dataset holds.

New sidecar `taxa.json` beside `datasets.json` (calcofi4db 4.9.0 `build_taxa_catalog()`, schema
`taxa.schema.json` 1.0, ~2.4 MB). One entry per `taxon` row **with an observation at or below it** —
the 1,506 observed plus their 904 ancestors, 2,410 entries — each carrying its accepted name and
common name, rank and taxonomic status, the WoRMS · ITIS · GBIF · NCBI · iNaturalist ids, the
`parent_taxon_key` and the flattened lineage, its `taxon_group` memberships, `direct{}` (the
observations keyed to it) and `rollup{}` (it and every descendant: observations, taxa, species,
datasets, year span), and one block per dataset that observed it — observations, samples, years,
per-year counts, life stages — ending in `sources[]`, the `dataset_taxon` rows that resolve to it:
**what that dataset calls the taxon**, flagged `synonym`, `sp_to_genus` (a "… sp." name resolved to
its genus), `rekeyed`, `id_conflict` or `no_name` (a code only). Measured over v2026.09.06's 1,917
`dataset_taxon` rows: 1,704 use the accepted name, 120 carry only a code, 93 use a different name.

The two id flags say different things, and the difference matters on a page. A taxon is keyed by
exactly one authority; only a disagreement *there* is a re-key. **27 rows are `rekeyed`, all
Farallon** — an ITIS TSN the source gave that ITIS itself has deprecated, the row keyed to the
successor (`taxon.notes`: "itis:174550 deprecated in ITIS -> itis:1255048"). **27 are
`id_conflict`, all ichthyoplankton** — `worms:`-keyed taxa whose source ITIS hint differs from the
`itis_id` WoRMS publishes as its external link (`taxon.notes`: "2026-08-05: itis_id 622362 via
WoRMS external link"). Nothing was re-keyed in those 27: two authorities' crosswalks disagree, and
that is what the pill says. `datasets[]` lists
the ten datasets carrying taxa with their catalog colour and, per dataset, the vocabulary rows that
have no observation anywhere — the list a provider wants and no page had.

The record is generated and gated. `check_taxa_catalog()` re-measures every count against the
release's own `obs_bio`, requires every `parent_taxon_key` to resolve inside the record (a page with
a dangling breadcrumb is a 404), requires the roots' rollups to sum to `obs_bio`'s 1,257,902 keyed
rows, and requires unique page slugs and known datasets and flags; `release_database.qmd` step 3b′
stops the release on any failure and `test_release.qmd` refuses to promote without an all-pass
`taxa_catalog` gate. `taxa.json` joins `RELEASE_REQUIRED_OBJECTS`, so a release that does not carry
it cannot be promoted.

**Consumers:** additive — no existing object, table or column changes. calcofi.io/species/ is
generated from this file (one page per `taxon_key`, at `/species/{key with ':' written '-'}/`); the
landing page's Life tile and numbers band read its `counts`. A consumer that wants the crosswalk
reads `taxa[].datasets[].sources[]` instead of joining `dataset_taxon` by hand.

## Five bottle series declare their physical bounds, and eleven impossible values leave

`calcofi_bottle` declared no bound on any of its 26 series, so v2026.09.06 published a
99.00 °C and a 56.87 °C at 50 m (2020-07-33P4, station 93.3/30 — the same two bottles
read 9.50 and 21.06 PSU), six potential densities of 216–251 kg/m³ (2014-11-32NM,
2015-04-32NM) and one surface oxygen of −200.2 ml/L / −8,740.6 µmol/kg / −3,605 %
saturation (2020-07-33P4, station 90/30). `ingest_calcofi_bottle.qmd` § Declare and
Enforce Physical Bounds now declares `temperature` −2…40 °C and `sigma_theta` 15…35 kg/m³
(the CTD's own bounds for the same quantities) and `oxygen_ml_l` −0.5…15,
`oxygen_umol_kg` −20…700, `oxygen_saturation` −1…250 — the oxygen floors just below
zero so the four Winkler zeros of the line 83.3 oxygen minimum (−0.010 ml/L, 550–570 m,
1995–2002) stay — and `drop_out_of_bounds()` removes the eleven rows before `obs` is
emitted, as the CTD and METS ingests already do. This was not a DBF-era 9-fill: no
bottle series carries a −99 / 999 pattern, and the 1,739 temperatures at exactly 9 or
99 are 9.0 °C readings. Salinity declares nothing yet — cruise 2021-05-3322 reads
24.19–27.06 PSU in 918 bottles to 568 m across 39 stations (Q13, `high`), a whole
cruise the provider must rule on before any floor is set. **Consumers:** `obs_env` loses
11 `calcofi_bottle` rows; `measurement_type.valid_min` / `valid_max` are populated for
the five series and `check_measurement_bounds()` treats them as declared.

## A label per crosswalk key: `metadata/variable.csv`

`measurement_type.variable` has said which raw series measure the same thing since 4.6.0, but there
was nowhere to put a name for the key itself — only `description` on each member row, a column note
("DO average station-corrected"). New registry **`metadata/variable.csv`** (`variable, label,
description, units, nerc_p01, category, is_unified`; calcofi4db `read_variable()` /
`register_variables()` / `check_variable_registry()`, mirroring the `measurement_type.csv` helpers)
carries one row per key the release carries with `variable` set. Seeded with the five pairs the
Explorer's `UNIFIED` already carries — `temperature`, `salinity`, `oxygen_ml_l`, `oxygen_umol_kg`,
`sigma_theta` — checked against D3's crosswalk rule (identical NERC P01 · same units or a declared
conversion · same kind of sample · not plausibly the same physical samples) by the new, reproducible
`libs/measure_variable_crosswalk.R`: of the **15 NERC P01 concepts shared by more than one released
env series** (84 series, 5 datasets, v2026.09.06), only these four pass all four criteria outright.

`sigma_theta` is the fifth and, measured strictly, does not: the bottle's own computation carries
NERC P01 `SIGTEQ01` ("by computation from salinity and potential temperature") while the CTD's
carries `SIGTPR01` ("by CTD and computation …") — two different concepts for the same physical
quantity. `variable.csv`'s `sigma_theta` row therefore declares no `nerc_p01` rather than picking a
side, the same exact-match rule as everywhere else in these registries; `register_variables()` and
`check_variable_registry()` both refuse a row whose `nerc_p01` disagrees with a member series' own
value, so this could not have been filled in by mistake. Everything else the crosswalk touches stays
apart: the CTD's own embedded `btl_*` bottle table (nitrate, nitrite, phosphate, silicate, ammonium,
phaeopigment, depth, chlorophyll, temperature) shares a P01 with the bottle dataset's series but
fails criterion (iv) — **measured**, 5,061 of `calcofi_bottle`'s 8,352 casts 1993–2021 (60.6%) have a
matching `calcofi_ctd-cast` cast at the same `site_key` within one hour (5,061 of 16,431 CTD casts,
30.8%), plausibly the same physical bottles. The bottle's `alkalinity_rep1` / `dic_rep1` replicates
and DIC's `alkalinity` / `dic` means share a P01 too but fail criterion (iii) (replicate vs mean);
two `proposed` questions ask the DIC provider whether the bottle's replicate is one of the two
analyses averaged into the reported value (`calcofi_dic_08`, `calcofi_dic_09`). **Consumers:**
additive — a new registry file and three new calcofi4db functions; `coverage.json`'s `variables[]`
gains `label` from this registry at the next step (WS-M2).
## Six underway and CTD series declare their physical bounds; the 9,895 °C sea surface and the PAR fills leave

v2026.09.06 published a **sea-surface temperature of 9,895 °C** (`calcofi_mets` `sst_c`: three
readings of 9,231–9,895 °C on 2016-07-32I1), an intake flow of exactly −99 L/min beside 39
smaller negatives (`uws_flow`, 2016), fourteen negative bottom depths (`bottom_depth_m`, five
cruises 2020–2022), a thermosalinograph salinity of 45.6 PSU (`tsg1_salinity_psu`), and from the
CTD files a surface PAR (`spar`) running from −3.07 × 10¹⁷ to 2.01 × 10¹⁶ µE/m²/s — 31,623 values
on ten cruises 1995–2008, 6 % of the series — and an in-water PAR (`par`) with 34,233 values at
exactly 9999, a fill, plus 1,065 more above 5,000 and eight below −100 (24 cruises, 1994–2025).
None of the six series declared a bound, so nothing caught any of it; the measurements catalog
(below) surfaced them on 2026-09-10 and Ben ruled them a certain bug, not a question.
`ingest_calcofi_mets.qmd` now declares `sst_c` −2…40 °C, `tsg1_salinity_psu` 0…45 PSU and
`bottom_depth_m` 0…11,000 m (the registry's own bounds for the same quantities on other
series) and `uws_flow` ≥ 0; `ingest_calcofi_ctd-cast.qmd` declares `par` and `spar`
−100…5,000 µE/m²/s (the sun delivers ~2,500 at the top of the atmosphere; a dark reading sits
within a few units of zero). Both ingests already ran `drop_out_of_bounds()` against the
registry, so the values leave at the ingest and each now asserts nothing remains outside a
declared bound. Not bounded, and noted for the provider: `sss_psu` reads below 20 PSU on a
quarter of its rows (a flushed intake, not a sentinel), `rel_humidity_pct` reaches 120 %, and
the CTD's `beam_attenuation` / `transmissometer` carry calibration negatives. **Consumers:**
`obs_env` loses 3 + 40 + 14 + 2 `calcofi_mets` rows and 31,623 + 35,306 `calcofi_ctd-cast`
rows at the release grain (the full-resolution `obs_mets_full` / `obs_ctd_full` lose more; the
ingests report the count); `measurement_type.valid_min` / `valid_max` are populated for the
six series; the measurements catalog reports a series' observed range within its declared
bounds and counts what fell outside.

## Every released measurement has a record: `measurements.json`, the measurements catalog

The release writes one more sidecar beside `taxa.json`: **`measurements.json`**, the environment
half of the catalog (plan 2026-09-10 § D2/D4, Appendix A; `calcofi4db::build_measurements_catalog()`,
schema `measurements.schema.json` 1.0). One entry per measurement **key** `obs_env` carries — the
registry's `variable` where one is set, so the bottle's `temperature` and the CTD's
`temperature_ave` are one page, else the `measurement_type` — and under it one `series[]` per
`measurement_type` × dataset with that dataset's own source column and flag column, its values by
year, calendar month, eight depth bands and quality code, the observed min / 5th / median / 95th /
max, the registry's declared bounds and the NERC P01 / P06 ids. Measured on v2026.09.06: **79
measurements over 84 series in 5 datasets, 25,006,583 values** (Physical Oceanography 39 ·
Productivity & Pigments 14 · Nutrients & Chemistry 12 · Carbonate System 6 · Meteorology & Sea State
4 · Picoplankton & Bacteria 4), 167 KB; `counts.full_rows` adds the two full-resolution
supplementals for the 316,328,163 the front door's band counts. A registry row that never reaches
`obs_env` from a supplemental's own source table — a raw CTD sensor, a thermosalinograph past the
first — gets no page and is listed under its dataset in `full_resolution_only[]` with the table it
does live in (21 for the CTD files, 37 for METS, none elsewhere). `related[]` names the other keys
sharing a NERC P01 concept that are kept apart on purpose, with the reason — all 76 directed pairs
carry one (`same_bottles` 36 · `underway_vs_cast` 16 · `sensor_vs_mean` 8 · `pre_qc_twin` 6 ·
`replicate_vs_mean` 4 · `paired_sensors` 4 · `same_casts` 2): P01 identity says two series name the
same quantity, never
that they may be pooled — the CTD files' own `btl_*` bottle table is plausibly the same physical
bottles as the bottle dataset. **A series' `observed{}` is computed within its declared bounds** and
what falls outside is counted in `out_of_bounds{n, min, max}`, so a page shows the range a reader
would use while the breach stays visible: the bottle's `temperature` reads 1.44–31.14 °C with
`out_of_bounds` `{n: 2, min: 56.87, max: 99.00}`, its `sigma_theta` 16.996–28.139 kg/m³ with six
values of 216.6–250.8, METS `sst_c` 0.007–25.89 °C with three of 9,231–9,895, and CTD `par` /
`spar` 4,997 µE/m²/s with 35,306 and 31,623 outside — the rows the two bounds entries above drop at
the ingest, still present in v2026.09.06 and now stated rather than averaged into a page's range.
Thirteen series carry `sentinel_suspected` (a declared bound broken, or — where nothing is declared
— an extreme both past ±99 and 100× the series' own 5th/95th percentile, which is what catches the
bottle's `r_oxygen_umol_kg` at −8,740 and the CTD's `specific_volume_anomaly` at −63,921); 18 series
still declare no bound at all. The raw counts are untouched, so the arithmetic gate still equals
`obs_env`'s row count. Nothing on a
measurement page is authored: the label comes from
`metadata/variable.csv` and, absent a row, falls back to the canonical series' registry description
carrying a `no_label` flag. `measurements.json` joins `RELEASE_REQUIRED_OBJECTS` and a
`measurements_catalog` gate in `test_release.qmd` feeds the promote gate — schema valid, the counts
re-measured against this release's own `obs_env`, and the sum of `series[].n_values` over every key
equal to `obs_env`'s row count, which is what catches a series counted twice. **Consumers:**
calcofi.io reads it to generate `/measurements/` and one page per key (the landing page's
Measurements index); `coverage.json`'s `variables[]` gains a `label` field from
`metadata/variable.csv` — filled for the five unified keys, which the CalCOFI Explorer may read in
place of its hard-coded `UNIFIED` labels — and `valid_min` / `valid_max` from the registry so a ramp
or an axis can be clipped at first paint. Five of the 79 measurements carry an authored label; the
other 74 fall back to their canonical series' description with a `no_label` flag. No released table, column or row changes.

# v2026.09.06

## The dataset catalog record says what a page needs to say (schema 1.1)

`datasets.json` grew five fields, all additive, all read from a registry the team already edits
(calcofi4db 4.5.0; UI plan 2026-09-05 § D-9). Each of them retires a hand-typed map in
calcofi.io's own generator — a fact with two homes drifts:

- `category.description` — the one line a category tile shows. Already a column of
  `metadata/category.csv`, simply not carried.
- `distributions[].grain_description` — what an ERDDAP grain *means*. A page that says
  `length/stage frequency` and nothing else asks the reader to guess.
- `objects[].table_description` — the first sentence of what `metadata.json` already says the
  table is, so a parquet row names more than a table and a size.
- `registrations[].id` and `.title` — the identifier a portal knows the dataset by
  (`edi.109.4`, `gov.noaa.nodc:0301029`, an OBIS uuid) and what it calls it. Curated in
  `metadata/distribution.csv` where a row exists — **all 31 rows that name one already did**,
  and every one agrees with `derive_registration_id()`, which is the same rule the site used as
  its fallback. The one row with no id is a UC San Diego Library *search* URL, which names none.
- `portals[]` — every portal the record can mention, with what it is, from `metadata/portal.csv`.
- **CalCOFI's own ERDDAP has one id, `erddap`** (calcofi4db 4.6.0). The record used to carry it
  twice — `erddap` from `portal.csv` and the registrations, `erddap-calcofi` from the
  distribution registry's vocabulary — so `portals[]` listed the same portal under both and a
  consumer had to look either up. `distribution_portals()`, `classify_portal()` and the seven
  legacy-id rows of `metadata/distribution.csv` now say `erddap`; the old value is rejected by
  `read_distribution_registry()` rather than aliased. **Consumers:** a reader keyed on the
  literal `erddap-calcofi` (calcofi.io's `_plugins/datasets.rb` accepted both) finds only `erddap`.
- **`distributions[]` opens with the dataset's STAC collection** (`format: stac`,
  `{stac root}/collections/{dataset_key}/collection.json`; calcofi4db 4.6.0). The catalog
  `build_stac()` writes was on the bucket but nothing in the record pointed at it, so the dataset
  pages linked a site-side guess. Holdings, which have no collection, get no row.

## Coverage measures the season, and a second extent

- `coverage.months` — observations by calendar month, twelve counts per dataset. CalCOFI is a
  quarterly survey, so *which* quarters a dataset covers is coverage; a years sparkline cannot
  show it.
- `coverage.bbox_robust` — the 2.5–97.5 percentile of a dataset's own sampling positions, with
  `n_positions`. **Not a correction.** A second, measured number beside the asserted `bbox` so
  the two can be compared, which is what the new `bbox_implausible` warning does. It fires for
  `swfsc_ichthyo`: its record extent reads 0–54° N × 180–77° W from bad upstream coordinates
  while its sampled positions sit in the California Current. The bbox is the provider's to fix —
  **question Q16 to SWFSC** (`metadata/swfsc/ichthyo/questions.csv`, `proposed`, asking whether
  there are sentinel or mis-signed coordinates and a flag to filter on) — and until it is
  answered the release carries both numbers so a consumer can choose. Nothing is deleted:
  `check_measurement_bounds()` bounds a *value*, not a coordinate.

**Consumers:** nothing removed or renamed, so a reader on schema 1.0 is unaffected.
`test_release.qmd` now asserts `schema_version == "1.1"` and blocks on
`grain_without_description`; `registration_without_id` and `bbox_implausible` are reported as
warnings a human reads. calcofi.io deletes its five marked fallbacks when this release renders.

## Every biological dataset can now leave as a Darwin Core Archive

`publish_to-obis.qmd` (generic, `calcofi4db::dwc_*()`, ≥ 4.4.0) builds one archive per dataset
whose taxa resolve to WoRMS — Event core from `sample`'s adjacency list, Occurrence from
`obs_bio` + `taxon`, eMoF from `sample_measurement` + `obs_attribute` + `obs_env`, `meta.xml`
from the term map and `eml.xml` from the release's own `eml/{dataset_key}.xml`. It supersedes
`publish_ichthyo_to-obis.qmd`, which read the `swfsc_ichthyo` source tables directly and has
been unrunnable since the core consolidation retired them, and which is why nine other
biological datasets had no OBIS route at all. Ten archives build clean at v2026.09.05:
213,813 / 482,250 / 613,576 events / occurrences / eMoF for ichthyo, plus cufes, bird-mammal,
phytoplankton, zooscan, euphausiids, zoodb, phyllosoma, dungeness-crab and mesopelagic-fish.
Nothing is uploaded by the pipeline: the IPT copy is a deliberate manual act gated on the
archive manifest's `content_hash`.

The vocabulary ids the registries carry now reach a portal for the first time.
`measurement_type.nerc_p01` / `units_nerc_p06` become `measurementTypeID` / `measurementUnitID`
(241,871 of ichthyo's 613,576 eMoF rows carry a P01, all of them a P06 — the published 2026-03
archive carried none); `gear.csv` supplies a per-gear `samplingProtocol` sentence in place of one
hand-typed string; `life_stage.csv` supplies `lifeStage`, and its two "not a life stage" values
(`damaged`, `invert`) go to `occurrenceRemarks` instead. An id absent from a registry ships empty,
never invented.

**`occurrenceStatus` is measured, not assumed.** Six datasets record their zeros (cufes,
phytoplankton, zoodb, zooscan, phyllosoma, dungeness-crab) and those rows publish as `absent`.
Four are positive-only (ichthyo, euphausiids, bird-mammal, mesopelagic-fish): a surveyed-empty
sample simply has no row, so an absence could only be derived from `sample_root` minus the
positives — a claim about a sampling protocol, not about the data. None is derived; each is a
question for its provider.

**Gaps the export measured, and did not paper over.** 409 `calcofi_phytoplankton` region pools
carry no `datetime`, so 64,643 of its occurrences cannot index at OBIS; 155 `cce-lter_zoodb` tows
carry neither date nor coordinates (12,573 records); 1,563 `swfsc_cufes` underway samples carry no
coordinates (8,897 records); 123 `farallon_bird-mammal` occurrences have no WoRMS id; and 26,049
`obs_bio` rows across four datasets carry a dataset-local taxon key with no scientific name
(zooscan 23,380, phytoplankton 1,906, bird-mammal 762, mesopelagic-fish 1) and cannot be
Occurrences at all. Each is reported per dataset, never dropped silently.

## A generic EDI publisher turns the release EML into a data package, per dataset

`publish_to-edi.qmd` (plan § D-6/D-8, WS-E3) is the third generic publisher over the
frozen release, alongside `publish_to-netcdf.qmd` and `publish_to-erddap.qmd`: parameterised
by `dataset_key` (default the three program datasets with no existing archive —
`calcofi_bottle`, `calcofi_ctd-cast`, `calcofi_mets`), it exports each core table's rows for
the dataset as a CSV `dataTable` entity, pairs them with the release's own `eml/{dataset_key}.xml`
(`calcofi4db::build_eml()`, entity `physical` rewritten from the release parquet object to the
exported CSV), and writes `data/edi/{dataset_key}/{dataset_key}_{version}/` plus a manifest
(`content_hash`, `package_id`, `evaluated_utc`, `uploaded_utc`). A shared vocabulary table with
no `dataset_key` column (`measurement_type`) is named whole as an `otherEntity` rather than
duplicated per dataset; a `supplemental` full-resolution table (`obs_ctd_full`, `obs_mets_full`
— hundreds of millions of rows, partitioned by `cruise_key` not `dataset_key`) is excluded and
the exclusion recorded in the EML's own `additionalMetadata`, never silently dropped.

**The non-interference rule from `publish_to-obis.qmd` applies here too**: a dataset whose own
`link_data_source` is itself an EDI/PASTA package, or whose record already carries a
`kind = "archive"` distribution on `portal %in% c("edi", "knb-lter-cce")`, is refused — reported,
not published — so a CCE-LTER-owned package (or any provider's own EDI record) is never
republished under a CalCOFI-owned one.

`EDIutils::evaluate_data_package()` runs against EDI's PASTA **staging** environment on every
render that has credentials (`EDI_KEY`, or `EDI_USER`/`EDI_PASS`); without them the notebook says
so and skips cleanly. `create_data_package()` / `update_data_package()` — which mint or revise a
real package — run only under `CALCOFI_PUBLISH_EDI=true`, against `env = "production"`, and
record the minted package id in the new `metadata/edi_packages.csv` registry. The pure
classification/entity-rewrite logic lives in `libs/edi_entities.R`
(`scripts/test_publish_edi.R`, no network).

## The release record now has a public rendering, one page per dataset

`datasets.json` (schema 1.0, `build_dataset_catalog()`) is no longer only a sidecar: calcofi.io
opens on the dataset grid it describes, and every dataset and holding has a page at
`https://calcofi.io/datasets/{dataset_key}/` with its coverage, every endpoint it can be reached
through, its registrations, its citation and schema.org JSON-LD. The machine surfaces ship with it —
`calcofi.io/data.json` (DCAT-US 1.1, harvestable by any CKAN), `calcofi.io/datasets/sitemap.xml`,
and `{dataset_key}.json` / `.jsonld` beside each page.

Nothing about a dataset is written in the landing repo: the pages are a rendering of the promoted
release, refreshed by `CalCOFI/CalCOFI.github.io` `refresh.yml` on the `gh_dispatch` row
`test_release.qmd` already carries, so they follow a promotion within minutes and can never describe
an unpromoted release. Until the next promoted release carries `datasets.json`, the site builds from
the 2026-09-05 staging record through a documented `DATASETS_RELEASE_URL` bridge.

**Consumers:** a record's `visibility: internal` is now load-bearing in public — such a dataset gets
no page, no sitemap entry, no `data.json` row and no search row. The two record gaps the pages found
are fixed in the same round (calcofi4db 4.2.x): ERDDAP titles no longer reach the record as a literal
`\u2014`, `coverage.variables[]` carry units and NERC P01 URIs, and `coverage.taxa[]` names the top
50 taxa so the catalog's search can match a taxon.

## Every dataset ships an EML 2.2 document: `eml/{dataset_key}.xml`

The release now writes **one EML 2.2 document per dataset** into `eml/` beside `datasets.json`
(`calcofi4db::build_eml()`, >= 4.2.0), generated from the record and the descriptive sidecar. It is
the metadata document every publisher shares: the Darwin Core archive's `eml.xml`, the EDI data
package, ERDDAP's globals and the dataset page's JSON-LD all derive from it, so those four cannot
disagree, because none of them is typed twice. Until now the only EML CalCOFI produced was
`publish_ichthyo_to-obis.qmd`'s, built from strings hand-typed inside that notebook — the one place
a provider cannot edit and the record cannot see — and only for `swfsc_ichthyo`.

Each document carries the title, short name and abstract from the record; the creators (the
sidecar's `creators[]`, else `pi_names` with the provider organization); the licence and its URL
from `metadata/license.csv`; the GCMD keywords under their thesaurus plus the category and the
observed variables; the **measured** geographic bounding box and year span, and the taxonomic
coverage `coverage.json` resolved (WoRMS / ITIS `taxonId` per taxon — 963 classifications for
`swfsc_ichthyo`); the methods, study extent and sampling description from the sidecar with
`metadata/gear.csv`'s `dwc_samplingProtocol` sentences for the dataset's `tow_type`s; a `dataTable`
per released table whose `attributeList` comes from `metadata.json`'s `columns{}` (label,
definition, unit, storage type) and whose `physical` block carries the content-addressed object's
bytes, SHA-256 and URL; and an `additionalMetadata` block with the release and dataset citations.

- **A release gate**: `check_eml()` runs `eml_validate()` against EML 2.2's XSDs (local, no network)
  plus the required-element checklist EDI's evaluate applies, and `assert_eml()` fails the release
  on any non-exempt error — `invalid_eml`, `no_title`, `no_abstract`, `no_creator`, `no_pub_date`,
  `no_license`, `no_geographic_coverage`, `no_temporal_coverage`, `no_data_table`. `eml/` joins
  `RELEASE_REQUIRED_OBJECTS`, so `promote_release()` refuses a release without it.
- **Nothing is invented.** An absent optional field is omitted; a missing required field is a
  finding, exempt only while an open/proposed `questions.csv` row on `related_table = dataset` names
  it — the same rule the citation contract uses. Two fallbacks are derivations from a registry, not
  values typed into code, and each is reported so it stays visible: an `organizationName`-only
  creator taken from `provider.csv` when the record names no person (4 of 16 datasets), and the
  CalCOFI role address `data@calcofi.io` as the contact when no provider address is on record
  (16 of 16 — `contact` is the emptiest field in the catalog and this is what it costs). A unit
  becomes an EML `standardUnit` only on an exact match; `count/10m2` and `count/1000m3` travel as
  `customUnit` carrying the release's own string rather than being coerced onto a near-neighbour.
- **Measured over the 16 records** (v2026.09.05 staging sidecars): 16/16 documents valid, 18 KB
  (`sio_pic-zooplankton`) to 366 KB (`swfsc_ichthyo`), 1.3 MB in all; 0 blocking findings; 6 `no_license` exempt
  on an open licence question (bottle Q10, ctd-cast Q28, mets Q29, picoplankton-bacteria Q06,
  pic-zooplankton Q08, ichthyo Q11); warnings `contact_role_address` x 16,
  `undocumented_attributes` x 16, `no_methods` x 14 (only ichthyo and the Dungeness crab have gear
  in `gear.csv`; no sidecar carries `methods_md` yet), `short_abstract` x 5 and
  `creator_from_provider` x 4, and `no_taxonomic_coverage` x 1 (`sio_pic-zooplankton`, whose taxa
  do not reach `coverage.json`). Every warning names a field a provider can fill in the Sheet.

## The release publishes a STAC catalog, and the sitemap follows the record

The release now also writes a static **SpatioTemporal Asset Catalog** (STAC 1.0.0) to
`gs://calcofi-db/stac/` — `calcofi4db::build_stac()` (≥ 4.3.0), a pure function of `datasets.json`,
`metadata.json` and `spatial_layers.json`: a root catalog, one collection per **public** dataset
(extent from the observed bbox and year span, `license`, `providers[]`, GCMD `keywords`,
`table:tables`, `sci:doi` / `sci:citation`), one **item per release** whose assets are that
dataset's parquet objects (`application/x-parquet`, `roles: [data]`, each with `table:columns` from
`metadata.json`, `file:size` and a sha256 `file:checksum`), its CF netCDF, its ERDDAP pages and its
ISO 19115 record, and one collection per spatial layer with its PMTiles. A `superseded` or
`retired` distribution is never published as an asset, and an `internal` dataset gets no collection.
`check_stac()` runs `stac-validator` when it is installed and always runs a structural check;
`test_release.qmd` fetches the published documents back off the bucket and re-checks them, so the
gate is on what is served, not on what was built. A staging run writes `stac-staging/`.
`stac-browser` at **calcofi.io/stac/** reads the root. **Consumers:** nothing changes for existing
readers — STAC is an addition beside `catalog.json`, and the pages keep reading `datasets.json`.

`datasets/sitemap.xml` (ODISCat record 3318) is now generated from the record too
(`build_datasets_sitemap()`): the calcofi.io dataset pages first — 16 datasets + 17 holdings — then
every `current`/`external` record at another portal, and **never** a `superseded` or `retired` one;
`lastmod` is the release date or the sidecar's own edit for a page, and what the portal itself said
for an external record. `observe_distributions()` asks each portal weekly by its `portal.csv`
`observe_method` and writes `metadata/distribution_observed.json` — 58 distributions at 2026-09-05
(32 curated rows + the holdings' links): 53 live, 4 EDI packages superseded by a newer revision, 1
unreachable. Nothing is ever deleted from `distribution.csv`, and an unanswered request is
`unreachable`, never `retired`.

## Every dataset has a record: `datasets.json` (the dataset catalog, Phase 0)

The release now writes **`datasets.json`** beside `catalog.json` — one generated record per
`dataset_key` (schema 1.0; `calcofi4db::build_dataset_catalog()`, ≥ 4.1.0) joining what the release
already measured (the `metadata.json` dataset block, `coverage.json` rolled up per dataset —
years, stations, variables, taxa, depth span, the env variables a dataset contributes to another
category — and the content-addressed `catalog.json` objects that belong to it) with the reviewable
registries and with what the live services answer at release time. Each record carries
`distributions[]` (every endpoint: parquet objects with bytes/sha256/since, the CF netCDF, the
ERDDAP ids that exist on erddap.calcofi.io, the ISO 19115 record, the ingest notebook, the
calcofi.org page, the source portal, and the curated mirrors/archives — CoastWatch, EDI, NCEI,
OBIS, the IPT — with `status` and `superseded_by`), `registrations[]` (per portal
`published | planned | n/a`; ERDDAP and OBIS measured, Zenodo from the release DOI), `status`
(stage, priority, issue, blockers, open questions) and `visibility` (`public | internal`). It also
lists `holdings[]` (datasets CalCOFI has but has not ingested, from a sidecar with
`status: planned | external | archived`) and `reference[]` (cruise, ship, grid, spatial, the 19
boundary layers, the GEBCO bathymetry). One `datasets/{dataset_key}.json` per dataset sits beside
it. Nothing on calcofi.io's dataset pages (Phase 1) is authored by hand: they read this file.

- **A release gate**: `check_dataset_catalog()` fails the release on a record without a name, a
  registered category and provider, a description, a bbox or a download; a missing citation is
  exempt only while a provider question covers it (the citation contract's rule); every listed URL
  must answer a one-byte ranged GET (behind `CALCOFI_SKIP_LINK_CHECK`); `datasets.json` joins
  `RELEASE_REQUIRED_OBJECTS`, so `promote_release()` refuses a release without it, and
  `test_release.qmd` checks the file against `datasets.schema.json`, counts it against
  `metadata.json` and re-runs the check before promoting. At v2026.09.04 the finding table is
  `no_citation` × 5 (zoodb, zooscan, farallon, pic-zooplankton, cufes — all exempt, questions open).
- **Three new registries** under `metadata/`: `distribution.csv` (27 curated endpoints —
  the OBIS dataset `0e223f55…` and its IPT resource `calcofi_ichthyo`, eight CoastWatch mirrors of
  the ichthyoplankton, the SIO hydrographic mirrors, EDI/NCEI/DataZoo records, and the seven legacy
  erddap.calcofi.io ids marked `superseded` with their successor), `portal.csv` (16 portals with
  `harvests_from_us` and `observe_method`) and the generated `holdings.csv`;
  `dataset_status.csv` gains `publish_ncei` and `publish_caloos`, and `publish_erddap` now says
  `done` for the 16 datasets erddap.calcofi.io serves.
- **Descriptive metadata leaves the notebooks** (plan § D-9): a dataset's citation, licence, DOI,
  links, contact, keywords, creators and narrative now live in
  `metadata/{provider}/{dataset}/dataset_meta.yml`, the file a provider edits through the
  `metadata` tab of their question Sheet; the notebook keeps the structural keys. `read_calcofi_meta()`
  merges the two, so the release `dataset` table and every consumer see exactly what they saw
  before; a descriptive key left in a notebook now fails the workflows index.
- `coverage.json` `datasets[]` gains `life_stages` per dataset (the dataset's own values).
- Imported the CalOOS working sheet (41 rows) via the new idempotent `scripts/import_caloos_sheet.R`: 24 rows
  matched to already-integrated datasets became `dataset_meta.proposed.yml` proposals (creators, contact,
  keywords, funding, associated parties, QC notes, maintenance) plus 5 new `distribution.csv` rows (3 CalOOS
  module ids, a DataZoo phytoplankton mirror, a NOAA seabird/mammal transect-effort source); 17 unmatched rows
  became new holding sidecars (`metadata/{provider}/{dataset}/dataset_meta.yml`), including the discovery that
  EDI package knb-lter-cce.104 is mislabeled in the sheet (titled "nitrate isotopes", actually POC/PON). Added
  providers `jcvi`, `calpoly`, `stanford`; added category *Genomics & eDNA* and widened *Nutrients & Chemistry*
  / *Phytoplankton*. Filled GCMD Science Keywords (`keywords_gcmd`, 2–5 each, verified against the live GCMD
  KMS export) for all 16 ingested datasets.
- Descriptive dataset metadata split out of the 16 ingest notebooks into per-dataset sidecars
  (`metadata/{provider}/{dataset}/dataset_meta.yml`), editable by providers in a new `metadata` tab of
  their Google Sheet; `scripts/migrate_dataset_meta.R` did the one-off move byte-identically (117 keys,
  comments preserved, the release `dataset` table unchanged before/after), `scripts/sync_dataset_meta_sheets.R`
  does the push/pull (a `holdings` tab in the `calcofi` Sheet is the triage board for the 17 holdings). Both sheet
  scripts now authenticate as the calcofi-admin service account only (`scripts/lib_google_auth.R`), never interactively.
- **sccoos gets a question/metadata Sheet, and two CalOOS-import findings are on record with providers.**
  `sync_dataset_meta_sheets.R push` can now create a provider's spreadsheet itself when none exists yet
  (sccoos: two holdings, no ingest, so the questions script had nothing of its own to push) — sccoos's
  `metadata` tab is live. Two findings from importing the CalOOS working sheet are open provider questions
  rather than asserted facts: CCE-LTER's `knb-lter-cce.104` accession names a POC/PON dataset, not the
  nitrate-isotope dataset the sheet describes (`cce-lter_poc-pon-cce-region` Q01); and the CC0 licence the
  sheet claims for four NOAA CoastWatch ERDDAP mirrors is not confirmed by their own `.das` `license`
  globals, which carry only the generic ERDDAP disclaimer (`swfsc_ichthyo` Q11, `swfsc_cufes` Q07,
  `calcofi_bottle` Q10, `sio_pic-zooplankton` Q08).
- **`climatology` re-exports byte-identically now** (calcofi4db 4.1.1). `clim_mean` / `clim_sd` came out
  of DuckDB's parallel `avg()` / `stddev_samp()` with last-bit differences (≤ 1.8e-16 relative) on every
  run, so 60 of 71 partitions re-uploaded and were stamped as changed at each re-cut even with no data
  change (v2026.09.04 vs its staging twin, and two staging runs on 2026-09-05). Both are now rounded to six
  decimal places — nine orders of magnitude above the noise, well below any instrument's resolution — so an
  unchanged climatology reuses its objects. Row counts, grouping and the 1993–2013 / ≥ 3-cruise definition are
  unchanged. **Consumers:** the next release's `climatology` values differ from v2026.09.04's beyond the 6th
  decimal only.

## ERDDAP's own globals now say what the record says (WS-P2)

`publish_to-erddap.qmd`'s generated `datasets.xml` no longer states a program-wide default for
things the record can answer per dataset. `infoUrl` is now the dataset's own
`https://calcofi.io/datasets/{dataset_key}/` page — built from the key, never a per-dataset URL
list — instead of `link_calcofi_org` (which many datasets do not carry) or the bare
`https://calcofi.org` fallback. `license` reads the dataset's own `dataset_meta.yml` `license` id
through `metadata/license.csv` (its full name, e.g. "Creative Commons Attribution 4.0
International") and states `not specified` rather than the previous blanket `CC-BY 4.0` default —
which had been asserting a licence for datasets (`calcofi_bottle` among them) whose own citation
questions are still open. New `creator_name` / `creator_type` / `creator_email` / `creator_url` /
`institution` / `keywords` globals resolve from the sidecar's `pi_names` / `contact` /
`keywords_gcmd`, falling back to the registered provider organization (`metadata/provider.csv`) —
never CalCOFI program-wide — and are omitted, not written as the literal string `"NA"`, when the
record states none. **Also fixed at the source (I-13):** `title_of()`'s dataset-block suffix
(" — observations", " — sampling events", …) used a real em dash, which erddap.calcofi.io's own
`allDatasets` metadata re-serializes as the six-character literal `"—"` — a plain hyphen
(" - ") reads the same and survives every consumer, so titles are now ASCII-safe at the source
instead of being decoded downstream (as `observe_distributions()`, calcofi4db ≥ 4.2.x, already
does for existing ERDDAP metadata). **Consumers:** erddap.calcofi.io's `datasets.xml` and its
served globals change on the next deploy; no table, column or row is affected.

# v2026.09.04

## `dataset_taxon` says what the source claimed; the bird rule reads the classification; common names have one written order

Three things about taxa change under consumers, all from the taxon crosswalk plan
(`.claude/plans/2026-09-02 Taxon crosswalk — …md`, Phase 1, calcofi4db 3.29.0). None of them
moves a key for a taxon released today — the Phase 1 gate staged the Farallon vocabulary through
the new path and reproduced its v2026.08.25 `dataset_taxon` slice 156/156 rows, key for key.

- **`dataset_taxon` gains one column, `ds_source_json`** — a JSON object of whatever ids and rank
  the *source* supplied for that local taxon (`{"itis_id":174715}`,
  `{"worms_id":217452,"itis_id":161729,"gbif_id":2415428}`; NULL where it supplied nothing).
  It sits beside `taxon.worms_id` / `itis_id`, which are what the *authority* says, so the two
  can be audited against each other (`json_extract(ds_source_json, '$.itis_id')`). Nothing is
  dropped or renamed. The column is populated as each taxon-bearing ingest re-runs; a shard that
  predates it carries NULL.
- **Birds key `itis:` because their class is Aves, not because a source flag said so.**
  The rule is now stated once, in `calcofi4db::taxon_key_of()`: `itis:<tsn>` exactly when the
  taxon's class (from the cached WoRMS/ITIS lineage) is Aves and an accepted TSN resolves,
  otherwise `worms:<aphia>`, otherwise a dataset-local key the release refuses. Before, only the
  Farallon census carried an `is_bird` column, so an Aves taxon reaching the release through any
  other dataset would have keyed `worms:` and one species could have carried two keys. Every
  released bird already satisfies the new rule (113 of 113 `itis:` vocabulary taxa are class Aves;
  no `worms:` vocabulary taxon is), so no key changes; a bird with no accepted TSN would now key
  `worms:` with a note in `taxon.notes` rather than silently.
- **`common_name` follows one written precedence, applied at the release:** a human choice in
  `metadata/taxon_common.csv` (now tagged `source = "manual"`, 44 rows) > the CalCOFI species
  list's own name (`swfsc_ichthyo`) > WoRMS when it offers exactly one English vernacular > any
  other dataset's own name, in `dataset_key` order > empty. Until now the order was whichever
  ingest's shard happened to win the merge. **Consumers:** measured against v2026.08.25 with the
  new `apply_taxon_common()`, **50 of 2,125 taxa change `common_name`** — 48 that had none gain
  the vernacular their dataset publishes (20 `cce-lter_zoodb` group labels such as "COPEPODA
  CALANOIDA CALANIDAE", 8 `cce-lter_zooscan` operational classes, 20 `calcofi_phytoplankton`
  functional-group labels including "other" — see the open question below), and two are renamed
  by the tie-break for two codes of one dataset sharing a key: the code whose name *is* the
  taxon's accepted name wins, then `ds_taxon_key`. So `itis:562561` *Pterodroma sandwichensis*
  becomes "Hawaiian Petrel" (Farallon HAPE) rather than the old trinomial's "Dark-Rumped Petrel"
  (DRPE), and `worms:275218` *Syngnathus californiensis* becomes "Kelp pipefish" (ichthyo 792)
  rather than "Bay pipefish" (ichthyo 788, *S. leptorhynchus*, which carries the kelp pipefish's
  AphiaID in the species list — swfsc/ichthyo Q13). `worms:126175` *Sebastes* keeps
  "Rockfishes" under the same rule (Phase 0's plain `ds_taxon_key` order would have made it
  "Sunset rockfish"). Per rank: 44 manual, 790 `swfsc_ichthyo`, 186 WoRMS single, 175 other
  datasets, 930 empty.
- **`taxon_group` comes from a registry.** `metadata/taxon_group.csv` declares
  `calcofi:seabirds` = every observed taxon of class Aves, `calcofi:marine_mammals` = class
  Mammalia, and the eight phytoplankton functional groups by `ds_common_name`. **Consumers:**
  `calcofi:marine_mammals` loses the two sea turtles (*Chelonia mydas* `worms:137206`,
  *Lepidochelys olivacea* `worms:220293`) that the Farallon arm's "not a bird" rule put there;
  `calcofi:seabirds` is unchanged (94).

Two findings from the Phase 1 measurement that this entry does *not* fix, because each changes
released keys and needs a decision:

- **Phytoplankton species identity is collapsed in every release since the ingest.** The source
  vocabulary carries an AphiaID for 309 of its 393 codes (294 distinct — *Coscinodiscus
  curvatulus*, *Prorocentrum micans*, …), but `metadata/taxon_override.csv`'s six functional-group
  rows match on `taxa` and an override replaces the id a row already has, so 171 codes key the
  class Bacillariophyceae `worms:148899`, 144 key Dinophyceae `worms:19542`, 53 Coccolithophyceae,
  4 Dictyochophyceae: **22 distinct `taxon_key`s for 393 codes**, and the functional-group
  `taxon_group` rows hold one taxon each. The fix is the override rows (match the nine idless
  codes on `species_code`, not the group on `taxa`) or the override rule (fill, never replace),
  and it belongs with the phytoplankton ingest's move to `append_dataset_taxon()` (Phase 3).
- Rank 4 of the common-name order publishes `calcofi_phytoplankton`'s functional-group label as
  a `common_name` ("other" for 8 taxa, "undefined (code not in source definitions; Q05)" for 9).
  The label is what that ingest put in `ds_common_name`; whether it should be there is the
  ingest's question, not the precedence's.

## Farallon bird and mammal observations now come from ERDDAP

The `farallon_bird-mammal` ingest reads NOAA's ERDDAP tables (`CAC_FI_SBAS_tr` / `_obs` / `_sp` on
oceanview.pfeg.noaa.gov; workflows PR #77) instead of the March-2022 CCE-LTER DataZoo 255 export —
download-first into `data/cache/`, archived beside the DataZoo files under
`gs://calcofi-files-public/archive/farallon/bird-mammal/erddap/`, the fetch time stamped in the
ingest's `metadata.json` `sources[]` (the first ingest to measure its own `source_accessed`). The
behavior-code lookup is not on ERDDAP and stays DataZoo-sourced. Measured 2026-09-03 against the
DataZoo build that v2026.08.25 released:

- **Rows.** The two sources are identical for 1987–2018 (60,715 shared transects; every
  observation row equal). ERDDAP adds 2019, 2020 and 2022 (3,216 transects, 6,020 observation
  rows) and 490 more transects for January 2021, and carries **no observations at all for 2021**
  although it lists 956 transects for `CAC2021_1` and `CAC2021_7` — DataZoo had 625 rows for
  `CAC2021_7`. Taken as served, not patched from DataZoo; asked as farallon Q11 (high). `sample`
  60,715 → 64,421; `obs` 66,344 → 69,661; `obs_attribute` 82,418 → 87,813. `cruise_key`
  resolves on 98.1 % of transects (was 98.8 %): `CAC2022_8` joins `CAC2021_7` and `Fronts_0711`
  as NULL because the ichthyo cruise reference has no August-2022 cruise.
- **The vocabulary is declared by the ingest and resolved by the package** — the first dataset on
  the taxon plan's generic path (D3): `append_dataset_taxon()` stages ERDDAP's `_sp` codes, with
  DataZoo's ITIS TSN per code (committed once as
  `metadata/farallon/bird-mammal/species_itis_datazoo.csv`) riding along as `ds_source_json`, the
  audit value rather than the key's source; `check_dataset_taxon()` gates the render (0
  findings). For the 154 codes both lists share **every `taxon_key` is unchanged**, and the 126
  `taxon` rows already released agree on all eight compared fields (ids, name, rank, class,
  parent, kingdom, family); ERDDAP's scientific names are newer for 48 codes (*Hydrobates*,
  *Ardenna*, *Urile*, …), which changes `dataset_taxon.ds_scientific_name` only. The 28
  "Unidentified …" classes resolve through `metadata/taxon_override.csv` rows (Aves `itis:174371`
  / Mammalia `worms:1837`) instead of a fallback hard-coded in calcofi4db's farallon arm, and the
  37 existing farallon override rows match on `ds_taxa_code`.
- **Three things the source forced.** `SBIG` appears twice in `_sp` ("Mew Gull", "Short-billed
  gull") and is staged once, as *Larus brachyrhynchus*. `MEGU` — 71 observations, absent from
  `_sp` — is the pre-2021 code for the same bird and now keys **`itis:1192602`** with `SBIG`
  rather than DataZoo's *Larus canus* `itis:176832` (WoRMS has no record for *L. brachyrhynchus*,
  so the key rests on ITIS alone; 53 `obs` rows change key; farallon Q10). Nine ERDDAP-only codes
  the observations use gain a key — `GUMU` `itis:177011` (270 `obs` rows), `UNLP` (91), `SCMU`
  `itis:1192605` (36), `LOTU` `worms:137205` (26), `TOSP` `itis:1255031` (16), `CHSP` as the ITIS
  subspecies `itis:1255264` (11), `NABO`, `MABO`, `UNMT` — so on the 65,855 `obs` rows both
  builds share `taxon_key` is NULL on 727 where it was NULL on 1,177 (450 gained, none lost); six
  are excluded as gear, fish or land birds (`CRAB FISH TUNA VEVE RAPT WIWA`) and 28 unreferenced
  ERDDAP-only codes wait for the provider's include flag (Q10). `CSLI` and `XAMU`, DataZoo rows no
  observation ever used, are gone (`CASL` and `GUMU`/`SCMU` carry those observations).
- **Consumers:** this dataset's `obs` gains 2019–2020 and 2022 and loses 2021; `dataset_taxon`
  156 → 164 rows, `ds_source_json` populated (123 rows carry a DataZoo TSN);
  `calcofi:seabirds` 94 → 99 taxa (`itis:176832` leaves, six enter). The transect-level columns
  ERDDAP lacks (start/stop positions, bottom depth, Julian date) never reached the core `sample`
  table, so nothing released loses a column.

Two of the 123 Farallon cruises reach the release as transects with no observation at all —
2021-01-33UD (490 transects) and 2022-10-33UD (260) — because ERDDAP serves their effort but none of
their sightings (Q11, high). They are allowed by name in `release_database.qmd`'s orphan-cruise ratchet
rather than dropped: the effort is real as published, and a sample with no observation row never enters
an Explorer denominator. The allowance falls to zero when Farallon Institute answers.

## Phytoplankton taxa are keyed to species again

v2026.08.25 released **22** distinct `taxon_key`s for the **393** `calcofi_phytoplankton` codes.
The source (Venrick's Definitions sheet, resolved to WoRMS in the ingest's `taxon_worms.csv`)
supplies an AphiaID for 309 of them — 294 distinct species, genera and varieties — and six
`metadata/taxon_override.csv` rows matched on the functional-group label (`taxa`: "diatom,
centric" → Bacillariophyceae, "dinoflagellate, thecate" → Dinophyceae, …) replaced the id of
*every* code in their group, so 302 species-resolved codes keyed their **class**. 124,586 of
159,804 phytoplankton observations (78 %) carried a class-level `taxon_key`, and nothing said so:
the override rows were doing exactly what they declared. "That was a seriously faulty ingest to
miss that" (Ben, 2026-09-04).

**The rule now (calcofi4db 3.33.0): an override never replaces an id the source supplied,
unless it names the row by the dataset's own code.** A registry row matched on a non-code column
(`ds_common_name`, `ds_scientific_name`; the arm's `taxa`) applies only where the source supplied
no `worms_id` / `itis_id`; a row matched on `ds_taxa_code` applies always. The functional group
is what `taxon_group` is for; the species keeps its key. `resolve_dataset_taxon()` reports how
many rows each override was *skipped* for, and `release_database.qmd` shows the same table
(`report_taxon_overrides()`) beside the authority-coverage gate, with `check_taxon_registries()`
now failing the release on a registry row naming a dataset nothing supplies.

Measured on a **rendered** `ingest_calcofi_phytoplankton.qmd` (2026-09-04, the migrated
notebook against calcofi4db 3.33.0): **393 codes → 309 distinct `taxon_key`s**, up from 22 —
299 `worms:` (the source's own AphiaIDs exactly as supplied and all WoRMS-accepted; the 6 class
keys for the 70 codes the source could not resolve; the 3 genus keys of the code-matched
override rows) + the 10 allow-listed local codes (Q05). **302 codes change key**, every one a
code the source had resolved; 91 are unchanged, and no code is added or lost. The ten override
rows matched 376 vocabulary rows, applied to 74 and were skipped for 302 — a skip is the rule
working, and it is now reported rather than silent. The `taxon` shard grows 50 → **542** rows
(287 vocabulary taxa + 195 lineage ancestors), `taxon_group`'s phytoplankton memberships 24 →
**311**, and of the 159,804 phytoplankton `obs` rows (0 with a NULL `taxon_key`) **124,586**
carry a different key than v2026.08.25 released.

One thing the collapse had been hiding: code 600 "*Actinocyclus*, uncertain species." was
resolved in `metadata/calcofi/phytoplankton/taxon_worms.csv` to AphiaID 196347 — *Actinocyclus*
Ehrenberg 1831, a **nudibranch** genus (Animalia / Mollusca / Gastropoda) — a homonym of the
centric diatom *Actinocyclus* C.G. Ehrenberg 1837 (148944, Chromista / Heterokontophyta /
Bacillariophyceae). Every diatom code keyed the same class, so a wrong genus was invisible. The
source file is fixed and the code keys `worms:148944` on its own; the code-matched override row
that stood in for the fix is dropped.

Two smaller rules landed with it:

- **A group label is never a `common_name`.** "other" (×9), "undefined (code not in source
  definitions; Q05)" (×9), "coccolithophore", "silicoflagellate" and ZooScan's "eggs",
  "multiples", "nauplii", "others" reached `taxon.common_name` through the "any other dataset's
  name" rank: a functional-group label is the `ds_common_name` of every code in the group.
  `apply_taxon_common()` refuses any `taxon_group.csv` label and the label of any dataset-local
  key — 24 taxa lose a name that was not one. The group's own name in `taxon_group` is unchanged.
- **A bird with no source id keys `itis:` through name → AphiaID → linked TSN.** The generic
  path now carries the TSN WoRMS links to a name-resolved AphiaID; Farallon's `GUMU`, `MABO` and
  `NABO` resolve without their override rows (`SCMU`, `TOSP`, `CHSP` still need theirs — WoRMS
  links no TSN). No released key changes.

**Consumers:** `dataset_taxon.taxon_key` changes for 302 of the 393 `calcofi_phytoplankton`
codes and, through it, `obs.taxon_key` / `obs_bio.taxon_key` on ~124,600 phytoplankton
observations (class key → species or genus key); `taxon` gains 482 rows (287 phytoplankton
vocabulary taxa + 195 ancestors); `taxon_group`'s phytoplankton memberships grow from 24 to
311 rows, so a consumer that grouped phytoplankton by class-level `taxon_key` should group by
`taxon_group` (the functional groups) or `taxon.class` instead; `taxon.common_name` becomes NULL
for the 24 taxa that carried a group or operational-class label.

## Every taxon-bearing ingest stages its own vocabulary

Until now, seven datasets' taxon vocabularies were read by a `switch()` arm inside `calcofi4db`
that knew each source table's name and column shape — `species`, `phyto_taxon`, `zoodb_taxon`,
`zooscan_taxon`, `euphausiids_taxon`, `mesopelagic_fish_taxon`, `bird_mammal_species`. That is
the pattern calcofi4db 3.0.0 deleted from the core projection, for the reason it deleted it: the
contract was implicit, so renaming or dropping a column in a notebook changed the taxonomy
**silently**. Dropping `itis_id` from the Farallon species table would have un-keyed every
seabird — 92 % of that dataset's observations — with no error anywhere.

The vocabulary is now **declared by the ingest that owns the dataset and resolved by the
package** (`append_dataset_taxon()` → `ensure_taxon_xref()` → `ensure_taxon_lineage()` →
`resolve_dataset_taxon()` → `build_taxon_reference()` / `build_taxon_group()` →
`check_dataset_taxon()`). The declaration is explicit and a deviation is a hard stop at ingest
time rather than an `NA` at release; the ids the source supplied ride along in
`dataset_taxon.ds_source_json`; the key authority is read from the **classification**, not from a
source flag. **calcofi4db 4.0.0 deletes the seven arms**, so there is one copy of each dataset's
taxonomy and adding a dataset touches zero lines of the package.

Each migrated ingest was rendered and its `dataset_taxon` slice compared, code for code, with the
one v2026.08.25 released:

| dataset | codes | `taxon_key` identical | changed | other difference |
|---|---|---|---|---|
| `swfsc_ichthyo` | 1,167 | 1,167 | 0 | — |
| `calcofi_phytoplankton` | 393 | 91 | **302** | the section above |
| `cce-lter_zoodb` | 33 | 33 | 0 | — |
| `cce-lter_zooscan` | 23 | 23 | 0 | — |
| `cce-lter_euphausiids` | 37 | 37 | 0 | one row leaves (below) |
| `sio_mesopelagic-fish` | 90 | 90 | 0 | — |
| `farallon_bird-mammal` | 164 | 164 | 0 | migrated earlier, re-checked |

`ds_scientific_name` and `ds_common_name` are unchanged on every shared code, no code is added or
lost, `check_dataset_taxon()` reports 0 findings for each, and each dataset's `obs.taxon_key` NULL
count is unchanged (0 for ichthyo, phytoplankton, zoodb, zooscan and euphausiids; 1 for
mesopelagic fish — `UnidentifiedFish`, as before).

Three things the migration settles rather than preserves:

- **A dataset's own codes decide which taxa key locally, one at a time.** ZooScan's four
  operational bioclasses (eggs, multiples, nauplii, others — Q03) and the ten phytoplankton codes
  the Definitions sheet never defines (Q05, plus the source's own "other") are declared in the
  notebook with a reason each, so a genuinely unresolved taxon fails the render instead of hiding
  among them. The release-time allowlist stays as the backstop.
- **`cce-lter_euphausiids:euphausiidae` (`worms:110671`) leaves `dataset_taxon`.** It was minted
  by the composite-measurement crosswalk from `metadata/measurement_taxon.csv`'s rows for the old
  single-`Abundance` export, and no observation ever referenced it — the BTEDB export is species-
  and life-stage-resolved and `obs` joins on the numeric `taxon_id`. A staged dataset's
  `measurement_taxon` rows are no longer read as a vocabulary, so the unreferenced row goes.
- **A functional-group label is what the source *calls* a row, so it is `ds_common_name`.**
  Phytoplankton's `taxa` column lands there, which is the column `taxon_group.csv` matches on and
  the column the six functional-group override rows now match on — the group is a group, not a key.

`swfsc_cufes`, `calcofi_phyllosoma` and `cdfw_dungeness-crab` are unaffected: their taxa live in
`measurement_type` names, and that path is untouched.

**Consumers:** additive except the phytoplankton re-keys described in the section above. No
column is added or removed, and no other dataset's `taxon_key` changes.

## Every dataset carries a checked citation and a registered license, and the release cites itself

Nothing validated attribution before this release: 8 of 16 datasets shipped `citation_main`
empty and 13 shipped `license` empty (the other 3 were the free text `"CC BY 4.0"`), nothing
compared any of it to the source, no consumer could tell when a source had been read, and the
integrated database itself had no citation. Attribution is now a contract checked like links
(`calcofi4db::check_dataset_citation()`, 3.30.0), enforced by the workflows index build and by
the `dataset_coverage` chunk of the release, with the network half behind the same
`CALCOFI_SKIP_LINK_CHECK` as the link probe:

- **Structural, always:** `citation_main` non-empty with a year and a locator (a DOI, a URL in
  the string, or `link_data_source`); `license` an active id in the new registry
  **`metadata/license.csv`** (`CC-BY-4.0`, `CC0-1.0`, `CC-BY-NC-4.0`, `CC-BY-SA-4.0`, `US-PD`,
  `custom` — which requires `license_url` — and `unknown`); `doi` bare. An error blocks unless
  the dataset's `questions.csv` holds an `open`/`proposed` row on `related_table = dataset`
  naming the field, so a gap is either fixed or on record with the provider — never silent.
- **Against the source's own authority:** EDI's cite service, an NCEI landing page's "Cite as",
  an ERDDAP `.das`, DataCite (`rightsList` SPDX id, doi.org content negotiation), a `HEAD` on
  every declared DOI. Fetches are cached in `metadata/{provider}/{dataset}/citation_authority.json`
  (7 written: phyllosoma, phytoplankton, euphausiids, dic, farallon, mesopelagic-fish, cufes);
  a difference is reported as `authority_drift` with both strings and **never written into the
  YAML** — the author's string is the record. Today: 4 datasets `ok`, 14 findings exempt under
  the `proposed` rows WS-A1 filed plus one new one (mets Q31: its citation has no year and
  calcofi.org states no publication date), 2 drift warnings (dic abbreviates the NCEI author
  names; mesopelagic-fish differs from DataCite's APA form in initials and `[Dataset]`).
- **`source_accessed` is measured, never asserted.** Each dataset's `source_accessed` (DATE) +
  `source_accessed_method` land on `dataset`: an ingest's own `stamp_source_access()` record
  (`download` / `file_mtime`, via `build_metadata_json(sources = )`) when it has one, else the
  last commit of its `manifest.json` sidecar (`sidecar_commit`). Measured now: 15 datasets
  2026-08-25 (the v2026.08.25 pipeline run, commit 3ee7479) and cdfw_dungeness-crab 2026-09-03
  (its examined-only re-run) — the date the ingest last ran, which is the honest bound until
  ingests stamp their downloads.
- **The release cites itself:** *CalCOFI (YYYY). CalCOFI Integrated Database, release
  vYYYY.MM.DD [Data set]. Scripps Institution of Oceanography, NOAA Fisheries, and California
  Department of Fish and Wildlife. https://doi.org/…* — `catalog.json` gains `citation` and
  `concept_doi` (Zenodo `10.5281/zenodo.22281994`; the version `doi` is written in by
  `publish_release_notes()` once the GitHub release tag mints it, catalog re-uploaded, objects
  untouched, `versions.json` records carry `doi`), and every `RELEASE_NOTES.md` appendix gains a
  **How to cite** section: the release line, then each dataset's `citation_main` · license.
  `.zenodo.json` and `CITATION.cff` at the repo root (generated by
  `scripts/build_citation_files.R`: the three partners as creators, every dataset's PIs as
  contributors, CC-BY-4.0 for the record while the code stays MIT) replace Zenodo's auto-filled
  "initial Zenodo release" metadata at the next tag.

**Consumers:** additive only. `dataset` gains `doi`, `license_url`, `acknowledgement`, `contact`
(from the YAML; empty where unset), `source_accessed`, `source_accessed_method`; `license` values
are SPDX ids (`CC-BY-4.0`, not `CC BY 4.0`); `metadata.json` `datasets[]` carries the same keys
plus `citation_others` as an array; `catalog.json` gains `citation`, `concept_doi` (and `doi`
once minted). Nothing is renamed or dropped.

## Every dataset's citation, license and DOI now carries the evidence for it, or a filed question

Eight of sixteen datasets shipped `citation_main` empty and thirteen shipped `license` empty, with
nothing checked against the source. Filled from each dataset's own authority (EDI's cite service +
its EML `intellectualRights`, ERDDAP `.das` globals, NCEI/DataCite landing pages, the DataZoo/
zoodb/zooscan portal policy panels), never invented: **calcofi_phytoplankton** and
**calcofi_phyllosoma** gained their EDI citation + DOI + license (CC0-1.0 and `custom`
respectively — reading the actual EML `intellectualRights` matters: EDI packages are *not*
uniformly CC-BY-4.0, and assuming so would have mislabeled both); **cce-lter_euphausiids** gained
its EDI citation + DOI + `custom` license + an `acknowledgement` field (new key, additive) carrying
the EML's required credit text; **cce-lter_zoodb** and **cce-lter_zooscan** gained a `custom`
license from their portals' Data Use Policy panels and had the NSF credit prose that was sitting in
`citation_others` moved into the new `acknowledgement` field (`citation_others` is reserved for
*additional* citations, not credit prose); **farallon_bird-mammal** and **swfsc_cufes** gained a
`custom` license pointing at their ERDDAP `.das`/data-sharing-agreement source. `calcofi_dic`,
`sio_mesopelagic-fish` and `cdfw_dungeness-crab` had their free-text `"CC BY 4.0"` normalized to
the SPDX id `CC-BY-4.0`; `dic` and `mesopelagic-fish` also gained a bare `doi:` field pulled from
their existing citation strings.

Where the source states nothing, the field stays empty rather than guessing, and a `proposed`
`questions.csv` row carries the value we'd apply once confirmed: a formal citation for zoodb (Q10),
zooscan (Q06), farallon (Q09), cufes (Q06) and pic-zooplankton (Q08, plus its license); a license
for cce-lter_picoplankton-bacteria (Q06); a citation year/URL, `US-PD` license and `pi_names` for
swfsc_ichthyo (Q10–Q12, the citation proposal reflecting the CSV export we actually ingest, dated
2025-03-24); a `CC-BY-4.0` license and `pi_names` for calcofi_bottle (Q10–Q11), calcofi_ctd-cast
(Q28–Q29, naming both Rasmus Swalethorp and Benjamin Gire) and calcofi_mets (Q29–Q30) — calcofi.org
states no license for any of its three datasets. 14 `questions.csv` rows filed across 10 files, all
`status = proposed`, `related_table = dataset`.

New additive `dataset_meta` keys used here: `doi`, `license_url`, `acknowledgement` — the columns
themselves (`ingest_yaml_to_dataset_df()` / `.dataset_entry()`) and `calcofi4db::
check_dataset_citation()` are WS-A0's, not yet merged onto this branch, so that check was not run;
`Rscript scripts/build_workflows_index.R` passes with and without `CALCOFI_SKIP_LINK_CHECK=1`
(22 links, 22 OK). No `dataset_name` / `category` / `color` / `coverage_*` changed, and no ingest
was re-run — `release_database.qmd` reads this YAML directly.

## `obs_bio` and `obs_env` are the observation tables; `obs` is a view and will be dropped in the next release

Until now the release shipped every observation row twice: `obs` (26,261,931 rows, 401 MB in 16
objects partitioned by `dataset_key`, plus a 200 MB single-file twin) and the browser-shaped pair
`obs_bio` + `obs_env` (the same rows, 22 + 287 MB) — and the copy that carried the effort
denominator was the *supplemental* one. `obs` partitioned by `dataset_key` answered no consumer's
question: an app wants one variable (`obs_env` is one ≤ 10 MB object per `measurement_type`) or the
whole bio realm (`obs_bio` is one 26 MB file), and it wants the gear and effort of the row's own
sample beside the count, not a join to `sample_measurement` on every query. So the pair becomes the
physical store and `obs` becomes a view (pre-release plan D-S1, calcofi4db 3.31.0):

- **`obs_bio` / `obs_env` gain `sample_key`, `measurement_prec` and `hex_id`** (keeping `value`,
  `root_id`, `hex7`), so each is a strict superset of `obs` under a name mapping — `realm` is the
  table, `value` is `measurement_value`. Without `sample_key` a consumer could reach only the root
  sample and lost the net / bottle grain. Both are **core** tables now (in the ERD, in
  `cc_get_db()`'s default set); `sample_root` stays supplemental. Measured on the v2026.08.28 staging
  release: `obs_bio` 21.8 → 25.6 MB, `obs_env` 286.7 → 317.2 MB (84 objects).
- **`obs` still ships this once**, and `catalog.json` marks it `deprecated: true`,
  `replaced_by: ["obs_bio", "obs_env"]`, `removed_in: "next"`; the catalog's new top-level **`views`**
  map carries `obs` → the UNION ALL that reconstructs its 18 columns under their original names
  (`SELECT obs_id, 'bio' AS realm, … value AS measurement_value … FROM {{obs_bio}} UNION ALL … FROM
  {{obs_env}}`). `calcofi4r::cc_get_db()` (1.17.0), `calcofi4py.cc_get_db()` (0.6.0) and db-query's
  `__TBL:obs__` create `obs` from that view, so `FROM obs` keeps working; the deprecated objects are
  read only where the view's sources are not loaded.
- **The gate**: `release_database.qmd` fails unless the pair reproduces `obs` per `(realm,
  dataset_key)` — row count, distinct `obs_id`s, an order-independent signature of every non-depth
  column — with no non-NULL depth changed (`check_obs_pair_parity()`; 15 groups, all equal on the
  staging release); `test_release.qmd` runs every `obs` contract row three ways (the deprecated
  objects, the view, the pair) and asserts the view's row counts and column order equal `obs`'s.
- **One deliberate difference.** A bio row whose depth is NULL in `obs` carries its sample's span
  through the pair — the tow's `depth_min_m`–`depth_max_m` — so through the view 482,250
  `swfsc_ichthyo` rows (100 % of that dataset; every other dataset's NULLs stay NULL because no
  span exists on `sample` either) now have a depth where `obs` had none. A non-NULL depth is never
  changed.

**Consumers:** read `obs_bio` / `obs_env` directly (`value`, no `realm`; effort and densities inline)
before the **next release**, when the `obs` objects are dropped and only the view remains. Through
`cc_get_db()` `SELECT * FROM obs` now returns columns in the table's order (`dataset_key` third)
where the remote view over the hive partitions returned it last; a direct reader of
`releases/{v}/parquet/obs/…` or `obs.parquet` (ERDDAP deploy, netCDF publish, the PostgreSQL
`release.*` views) is unaffected this release and must move to the pair or the catalog view by the
next. Known direct readers of `obs` to migrate: db-query (8 files), `apps/` (7), db-viz-station (5),
ctd-transects (2), db-viz-hex (2), `libs/publish_netcdf.R`, `scripts/render_release_views.R`.

### ERDDAP gains the effort denominator (D-S3)

`publish_to-erddap.qmd`'s `{dataset_key}` grain (`sql_obs()`) read `obs` + `taxon` + `sample`: a bare
count, no effort, no density — the reason erddap.calcofi.io looked "woefully absent" next to
CoastWatch's `erdCalCOFIlrvcnt`/`erdCalCOFIlrvstg` (`volume_sampled`, `standard_haul_factor`,
`percent_sorted`, `larvae_10m2`, `larvae_1000m3`), whose effort sat on the separate, un-joinable
`{dataset_key}_sample` grain. It now reads `obs_bio` (bio datasets) or `obs_env` (env datasets) —
each `dataset_key` is cleanly one realm (measured on the H1-schema rebuild of staging v2026.08.28: no
dataset splits bio/env) — **through the release catalog**
(`calcofi4r::cc_release_sources(catalog, "obs_bio"/"obs_env")`, resolved via
`libs/publish_netcdf.R`'s `cc_release_catalog()`), never a hand-built `releases/{v}/parquet` path.
Every existing column is kept; `tow_type`, `std_haul_factor`, `prop_sorted`, `volume_sampled_m3`,
`density_per_10m2`, `density_per_1000m3`, `effort_class`, `units` and `qual_ok` are added, already
computed onto the pair at release time — no join to `sample_measurement` here.

- **Falls back cleanly when a release predates D-S1.** The promoted v2026.08.25 has no `obs_bio`/
  `obs_env` in its catalog, so `HAS_OBS_PAIR` is `FALSE` and the grain reads the deprecated `obs`
  objects as before (verified live against v2026.08.25's real catalog — `cc_release_sources()`
  correctly errors "not in the catalog" and the notebook `cat()`s the fallback rather than failing).
- **New `datasets.xml` attributes**: `long_name`/`units`/`comment` on the new columns (the density
  and `effort_class` comments paraphrase `calcofi4r::cc_density_sql()`'s own documentation);
  `flag_values`/`flag_meanings` on `measurement_qual`, matched from `metadata/measurement_qual.csv`'s
  `code_set` (today only `bottle` and `ctd` are registered — matched by substring against
  `dataset_key`, so `swfsc_ichthyo` and the rest correctly get none rather than an invented one);
  `sdn_parameter_urn` from a `nerc_p01` column in `metadata/measurement_type.csv`, keyed by
  measurement_type name so it only ever lands on a `_sample` grain's pivoted effort column (never on
  a long `measurement_type`/`measurement_value` pair, which mixes quantities) — **inert today** (H2
  has not landed `nerc_p01` yet), mechanism verified with a synthetic value.
- **Investigated and NOT migrated**: `libs/publish_netcdf.R` itself has no literal `obs` reference
  (it is generic release-catalog plumbing, called with whatever table name a caller passes); the
  actual `obs` reads RELEASES.md flagged live in `publish_to-netcdf.qmd` (`CREATE TABLE obs AS …` and
  `obs_parts <- cc_release_partitions("obs", RELEASE)`, keyed by `dataset_key` from the partition
  path). Migrating it is **not mechanical**: `obs_bio` is a single unpartitioned file and `obs_env`
  is partitioned by `measurement_type`, not `dataset_key`, so the "read this dataset's one partition"
  strategy the whole ~800-line notebook is built around no longer holds for any env dataset (it would
  have to scan all 84 `obs_env` objects per dataset instead of one). Left for a dedicated follow-on.
  `scripts/render_release_views.R` also has no literal `obs` reference — its table names come from
  `../server/postgis/init/50_release_views.sql` (a sibling repo outside this brief); today it still
  resolves `obs` fine since the deprecated objects ship this release.

## The boundary layers describe themselves (`spatial_layers.json`)

The release gains one sidecar beside `coverage.json`: the boundary-layer registry
(`metadata/spatial_layers.csv` — the 19 drawable layers, their PMTiles archives, default symbology
and provenance) joined with what only the release knows: each layer's feature count, bbox, its
distinct names (the Explorer's by-name palette) and how many root samples fall inside it
(`sample_spatial`). The CalCOFI Explorer's Layers card reads this instead of hard-coding the layer
list, so a row Erin adds to the registry reaches the app at the next release with no code change
(calcofi4db 3.28.0 `build_spatial_layers()`). Not a table: `catalog.json` and consumers of the
parquet are untouched.

## The seafloor stamp runs anywhere, and an unexplained NULL fails the release

`seafloor_depth_m` is sampled from GEBCO 2025, and until now that meant one laptop's local
933 MB tile (`CALCOFI_GEBCO_TIF`'s default) — a machine without it could not run the release at
all. The same grid is now published as a streamable Cloud-Optimized GeoTIFF
(`gs://calcofi-db/bathymetry/gebco_2025_sub_ice_n90_w180_e90_cog.tif`), and the `depth_coverage`
chunk falls back to it over `/vsicurl/` range reads when no local file is present
(calcofi4db 3.27.0 `sample_seafloor()` accepts URL sources).

With that, a NULL `seafloor_depth_m` stops being one undifferentiated count: every NULL is now
classified (`calcofi4db::check_seafloor_nulls()`) as *no coordinates*, *NaN coordinate*,
*outside the GEBCO source tile* (all three are the owning ingest's `questions.csv` material —
at v2026.08.25 they were 1,360 ichthyo positions east of −90° plus 71 METS rows with no
latitude), or *inside the tile and still NULL* — which can only be a regression in the sampling
itself and now **fails the release**. Consumers see no schema change.

Alongside (not release content, but the same D29 change): `gebco_2025_calcofi.tif`, the crop
`calcofi4r::cc_bathy()` serves, was re-cut from lon −127 → −116.8 × lat 29.3 → 38.4 to
**lon −165 → −100 × lat 15 → 56** (Int16 COG) so all 360,568 released positions that fell outside
it — 24.7 %, silently reading `NA` depth — now sample a real value; `cc_bathy_depth()` warns
about the remainder instead of keeping quiet (calcofi4r 1.16.0).

## One climatology for every anomaly

Two products drew the same section — line 90, July 2026, temperature — and disagreed by the whole
signal: [ctd-transects](https://calcofi.io/ctd-transects/) showed +1 to +3.9 °C through the upper
100 m, the [Explorer](https://calcofi.io/explore/?lens=section) looked like nothing. The ocean was
not the reason. Each product computed its own baseline: ctd-transects a 1993–2013 monthly mean at 5 m
over *one arbitrary cast per grid cell*; the Explorer a mean over **all calendar months** of whatever
year range the slider held — a map of the seasonal cycle (line 90 surface: January 15.2, July 18.3,
annual 16.8 °C), which hid 1–1.5 °C of the winter and spring warmth outright; and
`calcofi4r::cc_climatology()` a third copy. The Explorer also painted +2 °C **blue**: Plotly's built-in
`RdBu` runs blue → red, the reverse of the ColorBrewer scale its name suggests.

The release now ships **`climatology`** (`calcofi4db::build_climatology()` ≥ 3.26.0): a plain mean of
the env realm of `obs` per **dataset × station × calendar month × 10 m floor depth bin × measurement
type** over **1993–2013** (Rasmus Swalethorp's CCIEA window; both phases of the 1997–99 ENSO inside it,
ends before the 2014–16 heatwave; stamped on every row as `clim_yr_min`/`clim_yr_max`), kept only where
**≥ 3 distinct cruises** contribute (`n_cruises` — a floor in observations is met by one cruise's four
casts in a nearshore cell), with `clim_n` and `clim_sd`. Partitioned by `measurement_type` like
`obs_env`. Why 10 m and not 5: `obs` carries the *thinned* CTD series (10 m grid + inflection points),
so at 5 m the off-grid bins held a third of the casts, sampled exactly where the profile bends, and
their means sat visibly off their neighbours' (station 60, July: 14.27 °C between 15.39 and 15.04).
ctd-transects, the Explorer's Sections lens and `cc_climatology()` all subtract this table now; a cell
that is absent has no baseline and its anomaly is blank, never zero. Under it the three products agree:
July 2026 on line 90 is +1.3 to +1.4 °C in the upper 50 m and +0.6 °C at 200–500 m by every reading.

**Consumers:** additive — one new default table with FKs to `grid`, `dataset` and `measurement_type`;
`cc_climatology()` returns the table's cells (with `n_cruises`) when the release has one and bins depth
by 10 m floor bins (was 5 m rounded) — `cc_transect_section()` follows. Not yet fixed: both section
products key a station on `grid_key`, and nearshore cells hold 2–4 real stations (`st30-ln90` = 90.30,
90.28, 90.27.7, 88.5/30.1); `sample.site_key` is the station and the sections will move to it.

## `coverage.json` carries taxa and categories, and `measurement_type` says which category and variable a type belongs to

The explorer's organism list waited on a 22 MB download and its variables were grouped by a keyword rule
ported from the station app. `coverage.json` (`calcofi4db::build_coverage()` ≥ 3.25.0) now carries
`taxa[]` — one row per taxon of the bio realm with names, rank, class, `n_obs`, year span, life stages and
its datasets — and `variables[].category` / `.variable` from two new `metadata/measurement_type.csv`
columns: **`category`** (one of the twelve in the new **`metadata/category.csv`** registry, which
`build_workflows_index.R` now enforces on every ingest's `category:`) and **`variable`** (the
cross-dataset crosswalk: the bottle's `temperature` and the CTD's `temperature_ave` are one variable).
Both are set with `calcofi4db::declare_measurement_fields()`, never a bare `write_csv`.

**Consumers:** additive — `coverage.json` gains keys, `measurement_type` gains two nullable columns.

## The release now cuts browser-shaped objects, and effort travels with every bio observation

Four new tables and one sidecar, built at release time by calcofi4db 3.24.0 for the CalCOFI Explorer
(plan `2026-08-28 CalCOFI Explorer …`, D4/D8), and available to every consumer:

- **`obs_bio`** (supplemental, one ~22 MB object) — the bio realm of `obs`, slim, with `root_id`,
  `year`/`quarter`/`depth_bin`, `units`, `qual_ok` (`cc_qual_ok_sql()` evaluated at release), the gear
  and effort of the observation's own sample (`tow_type`, `std_haul_factor`, `prop_sorted`,
  `volume_sampled_m3`), and **two canonical densities derived once and named** —
  `density_per_10m2` (areal: `count × std_haul_factor / prop_sorted` for C1/CB/CV/PV tows, published
  per-m² × 10) and `density_per_1000m3` (volumetric: `count / prop_sorted / volume_sampled × 1000` for
  any tow with a volume, published per-1000 m³ as is) — plus `effort_class`
  (`count_with_effort` 482 k rows, 1 dataset · `raw_count_no_effort` 355 k, 5 datasets ·
  `density_as_published` 155 k · `other_unit` 263 k). Areal and volumetric are never converted into
  each other. The expression is `calcofi4r::cc_density_sql()` ≡ `calcofi4py.density_sql()` ≡ the
  explorer's `sql/density.sql`, fixture-pinned byte for byte. `hex7` is one `UBIGINT` H3 cell at res 7;
  coarser parents are bit arithmetic (`h3_parent_sql()`), so a browser needs no `h3` extension.
- **`obs_env`** (supplemental, hive-partitioned by `measurement_type`: 84 objects, ≤ 10 MB each, 287 MB
  in all) — the env realm with the same columns, so one variable is one fetch.
- **`sample_root`** (supplemental) — one row per root sampling event with a dense, deterministic
  integer `root_id`; the join key the three objects share, and the cruise tracks.
- **`sample_spatial`** (core) — exact per-root-sample polygon membership for every polygon layer of
  `spatial`, computed once, chunked per layer (≈1 M memberships over 15 polygon layers; the four
  maritime-limit/port layers are lines and points and hold nothing). Replaces the per-app spatial join
  that exhausted the 16 GB server.
- **`coverage.json`** — n obs and root samples by dataset, dataset × station × year, dataset × year and
  dataset × variable (181 KB): the explorer's first paint and Task 14's variable-based inventory.

`metadata/measurement_type.csv` gains **`denominator`** (`area` | `volume` | `none`) so the vocabulary
is registry-owned. The default view of a taxon is the denominator that covers the most datasets *with
effort* — never largest-n (`cc_default_stage()` / `cc_default_denominator()`): Pacific sardine opens as
larva · per 10 m² · swfsc_ichthyo (6,158 rows; 1,262 manta rows excluded, available per 1000 m³), not
one number averaged over 62,898 rows in three units.

**Missing effort is an ingest task, and is now filed** — `swfsc_cufes` Q05 (pump volume), `calcofi_phyllosoma`
Q05 (volume filtered, proposed), `sio_mesopelagic-fish` Q08 (VolFilt, proposed), `farallon_bird-mammal` Q08
(transect area → a per-km² denominator, proposed), `cdfw_dungeness-crab` Q13; until they land those rows are
`raw_count_no_effort` and the app says so. **Also found by the cut:** every `swfsc_ichthyo` tow/net sample
has `depth_max_m = NULL`, so a net tow cannot be drawn as the integrated span it is (`swfsc_ichthyo` Q08).

**Consumers:** `cc_get_db()` gets `sample_spatial` by default; `obs_bio`/`obs_env`/`sample_root` are
`supplemental = TRUE` (opt in). `test_release.qmd` gains seven contract rows over the new objects.

## The Dungeness crab dataset is the examined samples

`cdfw_dungeness-crab` published its 1949–2009 sorting log's full 2,011 rows as effort-only `sample`
rows — 216 examined (sorted, each with a zero-valued *M. magister* absence `obs`) and 1,795 never
looked at. An unexamined archived jar is a fact of the deposit's sorting-log inventory, not a sample
of this dataset, so the 1,795 unsorted rows are now dropped from the core entirely rather than
carried as "sample row, no `obs`" — that shape was indistinguishable from every other reason a
sample might carry no observation. `sample` drops from 2,321 to **526** events (310 sorted
2008–2014 time-series subsamples + the 216 examined sorting-log tows); `obs` (1,456) is unchanged,
since the sorting log's absence rows were already scoped to examined tows only.
`coverage_temporal_observed` moves from a 1949 start (the full log's span) to the true examined
span, **1984-05-17 to 2014-05-03**; `coverage_spatial_observed`'s westward extent tightens from
164.1°W to 132.25°W, since the sorting log's most extreme west/north rows were all unsorted.

The California Digital Collections / UCSD Library Research Data Curation program deposited this
dataset on 2026-08-27, ahead of a minted DOI. `link_data_source` carries a placeholder Library
search URL (`https://library.ucsd.edu/dc/search?q=CalCOFI+Dungeness+crab+megalopae`, answers 200)
with a YAML comment marking it as a placeholder; `metadata/cdfw/dungeness-crab/questions.csv` Q14
tracks the DOI/object-URL ask, with the swap to `citation_main` + `link_data_source` proposed for
when it mints. The deposit's README reportedly corrects the sorting log's one positive-longitude
row (Q08) — that row is one of the dropped unsorted rows regardless, so it does not affect what
ships here; the sign fix will be applied once the deposit zips are in hand.

**Consumers:** `sample` row count and the dataset's temporal/spatial coverage change as above; no
schema change.

## The bottle's reported (`r_*`) series are interpolated, and say so

The bottle's six pre-QC `r_*` measurement types (`r_ammonium`, `r_depth`, `r_dynamic_height`,
`r_oxygen_umol_kg`, `r_salinity_sva`, `r_temperature`) carried an empty `derivation` and
`is_canonical = TRUE`, so nothing on the released type itself said they were anything other than
another canonical series a consumer could compare or interpolate from. Rasmus Swalethorp (SIO CTD
data team) confirmed 2026-09-01 (`metadata/calcofi/bottle/questions.csv` Q09): the `r_*` columns
are values *already* interpolated to standard depths in decodr, pre-QC and unflagged by design —
"when we do any kinds of data interpolations ... we should not use already interpolated data points
from the bottle database." `measurement_type.csv` now records that as `derivation` on all six types
and flips `is_canonical` to `FALSE`; `release_database.qmd` gates the release on no `r_*` type ever
carrying a `variable` crosswalk entry (the mechanism a consumer would use to compare it across
datasets in the first place).

**Consumers:** `is_canonical` flips TRUE → FALSE on `r_ammonium`, `r_depth`, `r_dynamic_height`,
`r_oxygen_umol_kg`, `r_salinity_sva`, `r_temperature` — any query selecting the default/canonical
`measurement_type` set for `calcofi_bottle` stops returning these six; they remain in `obs` under
an explicit `measurement_type` filter, now documented as pre-QC and not for further interpolation.

## Accepted CTD QC flags have a bridge to the release (unrun this round)

`ingest_calcofi_ctd-cast.qmd` gains an `apply_accepted_flags` chunk: it downloads the CTD team's
nightly-snapshotted, curator-accepted flag ledger (`gs://calcofi-db/qc/ctd/flag_accepted.parquet`,
from the PostgreSQL `ctd.flag` table — see `CLAUDE.md` § *The CTD team's PostgreSQL database*),
joins each flag to the scan it names via `(archive, _source_file, cast_key, depth_m)`, and
overwrites `ctd_measurement.measurement_qual` for the match; `release_database.qmd` gains a
warn-only `qc_flags_pending` chunk reporting the gap between the snapshot and what the last CTD
ingest render applied. **This chunk ships unrun**: the snapshot is a 600-byte header-only parquet
(0 accepted flags, last modified 2026-08-19) — the CTD team has not accepted a flag through the
ledger yet, and the CTD ingest is not re-run this round (128 min; see the "Avoiding the CTD
ingest" plan). It takes effect at the next CTD ingest render.

## Rasmus's other CTD/bottle answers become registry facts

`metadata/calcofi/bottle/questions.csv` Q09 (R_* quality-code inheritance) is `answered` — R_*
stays unflagged, and the P_qual-vs-phosphate half is split into its own row (Q12, still open, for
Ben G). `metadata/calcofi/ctd-cast/questions.csv`: Q27 (Rathburn core-station casts) is `answered`
— continue to exclude; Q09 (sensor-selection codes 1/2) is `answered` on the codes' meaning
(matches `metadata/measurement_qual.csv`), leaving the averaged-canonical-type propagation policy
as unimplemented follow-on work, not a further provider question; two new rows record answers that
were emailed 2026-08-24 but never filed — Q30 (the `orig*`/`uncorrected/` exclusion and
`separate_runs/` retention, answered) and Q31 (the seafloor-vs-GEBCO "large discrepancy" threshold,
proposed at > 500 m or > 25% beyond the deepest neighbouring cell, per the ratchet in `CLAUDE.md`
§ *Depth is a coordinate*).

## `measurement_type` carries the controlled-vocabulary ids a portal export needs

A CalCOFI measurement has always said what it is in CalCOFI's own words — `nitrate`, `umol/L`.
Every export to a portal that speaks Darwin Core or OBIS ENV-DATA then had to guess the
corresponding controlled term, and `publish_ichthyo_to-obis.qmd` did not guess: it wrote
`measurementTypeID = NA_character_` on all three of its extended-measurement blocks, because
there was nowhere in the repo for the id to live. Now there is, and it is the same registry the
release publishes (pre-release plan decision D-S2; `calcofi4db::declare_measurement_fields()`
sets them, never a bare `write_csv()`).

- **`measurement_type` gains `nerc_p01` and `units_nerc_p06`** — full NERC concept URIs for
  OBIS/DwC eMoF's `measurementTypeID` (BODC Parameter Usage Vocabulary P01) and
  `measurementUnitID` (P06). **115 of 200 types carry a P01 id; 174 of 200 carry a P06 unit id**
  (resolved against the live NVS SPARQL endpoint, 2026-09-03, deprecated concepts excluded).
- **Empty means "no concept says exactly this", never "not looked at".** An id is written only
  on an *exact* vocabulary match: a concept every one of whose stated facets — quantity, matrix,
  phase, method — this registry or the dataset's documented protocol actually supplies. A generic
  concept is an exact match at coarser specificity (`TEMPPR01`, *Temperature of the water body*,
  for a QC'd bottle temperature); one that adds a facet nobody recorded is not, which is why PAR
  is empty (`IRRDUV01` pins it to a cosine-collector radiometer) and shortwave/longwave radiation
  are empty (P01 separates downwelling from upwelling; the mets registry says only "radiation").
  `nerc_uri_prefixes()` rejects a P06 URI pasted into the P01 column.
- **The 85 types with no P01 are mostly not gaps.** **29** are taxon-bearing abundance, biomass or
  size types, where P01 encodes the taxon *in the concept* and CalCOFI carries it in `taxon_key` —
  a per-type id there would be wrong, not missing. **8** are event-level effort and sub-occurrence
  attributes (`std_haul_factor`, `prop_sorted`, `volume_sampled`, the two displacement-volume
  biomasses, `settled_volume_ml`, `stage`, `behavior`) that BODC does not model as parameters.
  The remainder split three ways: **derived or raw-instrument series** the vocabulary does not
  describe (`dynamic_height`, `specific_volume_anomaly`, `r_salinity_sva`, the `pred_*` model
  outputs, the `est_*` corrected estimates, the `*_v` sensor voltages, `dic_valve`,
  `unknown_measurement_1`/`_2`); **quantities P01 simply lacks** (dynamic height, specific volume
  anomaly, and the `c14_*` production types whose mgC/m³/half-light-day time base P06 has no unit
  for); and **quantities under-documented at the source**, which is where the useful questions are —
  the transmissometer (wavelength and path length unrecorded), `atm_pressure_slc_mb` (P01's
  sea-level-corrected concepts all name a barometer), `wave_height` / `wave_period` (P01 has only
  *significant* height and WMO-coded period), `long_wave_rad` / `short_wave_rad` (up- or
  downwelling not recorded), `het_bacteria` and `picoeukaryotes` (the flow-cytometry gating is not
  recorded), and `bottom_depth` (P01's sea-floor depth concepts all name an echo sounder).
- **One finding worth a provider's eye.** `r_ammonium` and `btl_ammonium` take P01 `AMONZZXX`
  (ammonium, NH4+) because their source columns say ammonium; the QC'd `ammonia` is left **empty**,
  because its source column is the bottle database's `NH3uM`, "Micromoles Ammonia per liter of
  seawater", and P01 keeps ammonia (NH3) and ammonium (NH4+) as separate concepts. The three are
  the same measurement, so one of the two source labels is wrong — visible now instead of resolved
  by assumption. Relates to `calcofi_bottle` Q05.

## Two new vocabulary registries: `metadata/life_stage.csv` and `metadata/gear.csv`

Neither is released as a table; both are the reference an export reads, and both follow the same
exact-match rule.

- **`life_stage.csv`** covers all **23** distinct `obs.life_stage` values, with the DwC `lifeStage`
  label and the NERC S11 concept URI where one exists (**10 of 23**), plus `life_stage_parent` for
  a substage S11 does not carve (`furcilia F1`–`F7` roll up to `furcilia`, `calyptopis C1`–`C3` to
  `calyptopis`). Two values are recorded as **not life stages at all**: euphausiid `damaged`
  (specimens too damaged to stage — `occurrenceRemarks`) and ichthyo `invert` (a provenance flag
  for the merged SWFSC invertebrate counts). `phyllosoma` has no S11 concept. And the release
  ships both `larva` (ichthyo) and `larvae` (euphausiids) for the same concept — a normalization
  gap on the euphausiid vocabulary, now visible in the registry rather than in the data alone.
- **`gear.csv`** covers all **11** `sample.tow_type` codes with a `dwc_samplingProtocol` sentence
  and the NERC L22 device URI where one is exact (**4 of 11**): `C1` → *1-metre ring net*, whose
  L22 concept states the same 1-m diameter **and** 0.8 m² mouth area the SWFSC lookup does;
  `CB` and `DC` → the generic *Bongo net* (L22 is a device catalogue, so the 600 m `DC` protocol
  does not change the device); `MT` → *Manta net*. `CV` and `PV` (the CalVET / PairoVET vertical
  egg nets) have no L22 concept at all, and `OBLIQUE` on the crab dataset is a tow geometry with
  the gear unrecorded.

## `field_dictionary` says which Darwin Core term each canonical field publishes as

`dwc_term` holds the full DwC term URI for the **12 of 57** fields one term means exactly
(`decimalLatitude`, `decimalLongitude`, `locationID`, `footprintWKT`, `eventDate`,
`scientificName`, `vernacularName`, `lifeStage`, `organismQuantity`, `sampleSizeValue`,
`measurementType`, `measurementValue`); a field Darwin Core *splits* (`depth_m` →
`minimum`/`maximumDepthInMeters`) or has no term for stays empty, and `docs/db.qmd`'s new
"Darwin Core / OBIS ENV-DATA mapping" section carries the constructions no single term can
express — `scientificNameID` from `taxon_key`, the `eventID`/`parentEventID` hierarchy from
`sample_key`/`parent_sample_key`, `organismQuantityType` from the density denominator.

Fixed on the way: `libs/build_field_dictionary.R` calls itself re-runnable but had drifted four
rows behind the CSV (`seafloor_depth_m`, `date_min`, `date_max`, `cruise_key_method` were added by
hand), so running it would have silently deleted them. It is true again.

**Consumers:** additive only — two columns on the released `measurement_type` table, and two new
files under `metadata/` that no release table reads. Nothing is renamed or dropped.

## The provider's own identifiers are columns, and the cruise key is checked against the cruise

Ed Weber asked (2026-09-02) that the integrated database adopt NOAA's UUIDs. It carries them now
as typed columns beside the namespaced keys it joins on: `sample.source_uuid` — the SWFSC site,
tow or net UUID exactly as the export ships it (NULL for the 15 datasets that mint none);
`sample.station_uuid` + `station_uuid_method` — the SWFSC station occupation any event belongs to
(ichthyo's own site/tow/net rows: their own site, `self`; a foreign row parented directly to an
ichthyo site, e.g. the Dungeness crab's examined subsamples: `parent`; every other dataset's root
sample: matched on cruise + station + occupation order (`order_occ`), or on a unique occupation
within 24 h (`datetime`) — measured at v2026.08.25, 78.0% of 35,644 bottle casts and 80.3% of
19,242 CTD casts resolve; the rest are pre-1951 or cruises the export has no stations for);
`cruise.cruise_uuid` documented as the public join key to NOAA's database (it already shipped,
691/691 populated — only its `field_dictionary.csv` note was wrong).

The `cruise` reference is completed by the release (691 → 843 rows: 152 cruises the bottle, CTD,
METS and picoplankton sources designate that the SWFSC export has no stations for — 1949–1950 and
2016–2026 mostly — stamped `cruise_key_method = 'derived'` with the datasets that carry them,
`cruise.cruise_key_datasets`), so every `sample.cruise_key` now names a cruise; before this,
153,306 sample rows and 3.8M observations keyed cruises the reference lacked, and nothing failed.
The Bold Horizon July 2019 cruise had been released as `cruise_key = "2019-07-"` (the source ship
lookup has no NODC code for it, and the correction that patches it used to run *after* the cruise
key was minted; 2,255 rows in five datasets) and is now `2019-07-39C2`
(`metadata/swfsc/ichthyo/questions.csv` Q14).

`calcofi4db::check_cruise_key_integrity()` fails the release on a malformed `cruise_key`, a key
naming no `cruise` row, a NODC that is not the cruise's ship, a `date_ym` that disagrees with the
key, an ichthyo site whose `cruise_uuid` and `cruise_key` disagree, or an event more than 31 days
outside its cruise's span (seven `calcofi_ctd-cast` casts with 1997 and 2012 timestamps inside
1999 and 2013 archives are named exceptions — `metadata/calcofi/ctd-cast/questions.csv` Q32) — plus
three ratchets (derived-row count, span overlaps between two cruises of one ship, and the
per-dataset `NULL cruise_key` backlog, largest for `calcofi_dic`, whose unmatched Niskins carry no
cruise designation at all — `metadata/calcofi/dic/questions.csv` Q07). **Consumers:** additive —
`source_uuid` + `station_uuid` + `station_uuid_method` on `sample`, `cruise_key_method` +
`cruise_key_datasets` on `cruise`, 152 new `cruise` rows; `cruise_key` values change only for Bold
Horizon 2019-07.

# v2026.08.25

## `sample` is unique on its key — the 4,855-duplicate bug is fixed, and a gate now guards it

An earlier same-day cut of v2026.08.25 shipped `sample` with 1,472,100 rows for 1,467,245 distinct `sample_key`s — 3,345 bottles,
150 casts, 133 ichthyo sites and 13 underway samples appeared twice, identical except for a
`seafloor_depth_m` differing in the 11th decimal. The seafloor stamp (new in that release) collapsed
positions with `unique()` but joined them back with `merge()`, which compares coordinates as
15-significant-digit strings — two positions differing past that digit both matched every sample at
either. Nothing checked `sample` for uniqueness; the release only warned on `ship` and `cruise`.
76,320 `obs` rows (35,047 bottle, 31,057 CTD, 6,032 zooscan, 1,482 ichthyo, …) joined twice through
those samples, so any count or join keyed on `sample` over-counted them by exactly 2×.

- `sample` is unique on `sample_key` again (calcofi4db 3.23.3 maps positions back by exact index and
  errors on a duplicate), and `check_core_pk_unique()` **fails the release** on any core table that is
  not unique on its primary key.
- **Consumers:** anything built from v2026.08.25 (the cruise, hex and CTD apps' local databases, the
  station portal's derived JSON) over-counted those 4,855 samples until rebuilt on this release.

## Release tables are content-addressed, and written deterministically

Between v2026.08.14 and v2026.08.25 only 52 MB of the 2.09 GB release was byte-identical, and
tables whose row counts had not changed (`obs_mets_full`, `taxon`, `cruise`, `measurement_type`)
still differed byte-for-byte: the release writes carried no total order and ran multi-threaded.
Every released table is now written by one function with a unique `ORDER BY`, a single writer
thread and pinned parquet options, so the same rows always give the same bytes.

- **Schema:** the provenance columns (`_source_file`, `_source_row`, `_source_uuid`,
  `_ingested_at`) that `cruise`, `ship`, `lookup` and a few reference tables still carried are
  no longer in the release — `_ingested_at` changed on every ingest and would have made every
  table look changed. `lookup` and `spatial_attribute` are exported from the assembled
  database like every other table instead of being copied from the ingest bucket.
- **`catalog.json`** keeps `name`/`rows`/`partitioned`/`supplemental` and adds, per table,
  `content_hash`, `bytes` and `objects[]` — one entry per parquet object with its `path`,
  `bytes`, `sha256`, `content_hash` and `since` (the first release that shipped that content;
  for partitioned tables, per partition). Consumers that only read table names are unaffected.
- **Uploads:** an object whose content is unchanged since the previous release is reused (GCS
  server-side copy) rather than uploaded; a release's upload is now its delta.
- **Where the bytes live.** Each object is stored once, under
  `gs://calcofi-db/ducklake/tables/{table}/{content_hash}/{table}.parquet` (partitioned tables:
  `…/{table}/{col}={value}/{content_hash}/data_0.parquet`), and every release whose catalog
  points at it shares it. The familiar `releases/{version}/parquet/{table}.parquet` path is a
  real copy **only for the promoted version and the consolidated ones** (below); on
  `https://storage.calcofi.io/calcofi-db/…` a legacy path that has no copy redirects (302) to the
  canonical object while it exists. Resolve tables through `catalog.json` `objects[].path` —
  `calcofi4r::cc_release_sources()` (1.11.0), `calcofi4py.release_sources()` (0.4.0), and the
  same rule in db-query, db-viz-station, ctd-transects, db-viz-hex, the apps, ERDDAP's parquet
  sync and the PostgreSQL `release.*` views — rather than building the path by hand.

## Archive thinning: consolidated and retired versions

28 releases held 157 GB, most of it byte-identical tables re-uploaded under a new version
directory. `versions.json` now says which versions keep their parquet: `consolidated: true` for
v2026.04.08 (last per-dataset schema), v2026.05.14 (docs examples pin it), v2026.06.26,
v2026.07.17, v2026.08.14 and v2026.08.25, plus always the promoted version and the one before
it (`metadata/release_policy.yml`). Every other version keeps its `catalog.json`,
`metadata.json`, `relationships.json` and `RELEASE_NOTES.md` — the record stays complete — and
loses its `parquet/`; its entry carries `retired: {retired_utc, to, reason}` naming the nearest
kept version, `cc_get_db()` and `cc_get_db` (py) refuse it with that name, and its release page
says so. Pin a consolidated version for reproducibility; pin any other and plan to move.

## A quality flag now reaches every consumer, not just the database

Ralf Goericke reported a 2.18 ml/L oxygen spike at 1,144 m on station 080.0 160.0 in the
station data finder. The value is real and *was already flagged*: bottle 198640 of cast 7644
(cruise 5508BD, R/V Black Douglas, 3 Sep 1955) carries `O_qual = 8` (suspect) in the CalCOFI
Bottle Database. Two gaps let it through. The registry mapped `o_qual` onto `oxygen_ml_l` and
`oxygen_saturation` but not `oxygen_umol_kg` — the form the app plots — so the flag was dropped at
ingest; and no consumer filtered on `measurement_qual` at all.

- `oxygen_umol_kg` now carries `o_qual`; the CTD unit-conversion siblings (`oxygen_umol_kg_1/2`,
  `oxygen_saturation_1/2`, `potential_temperature_1/2`) carry their sensor's `ox1q`/`ox2q`/
  `temp1q`/`temp2q`. The bottle ingest writes `8`, not `8.0`, like the CTD ingest.
- The pre-QC `r_*` bottle types deliberately stay unflagged (Q09 to the provider): code 6 "OK but
  taken from CTD" describes a substitution made *during* QC and would mislabel ~36k rows.
- **Consumers:** one NULL-safe predicate per language — `calcofi4r::cc_qual_ok_sql()` (1.9.0),
  `calcofi4py.qual_ok_sql()` (0.3.7), db-query `qualOkSQL()` — applied in db-viz-station,
  db-viz-hex, ctd-transects, ctd-viz, db-query and the calcofi4r matchers/transects. On this
  release it excludes 35,587 bottle, 6,138 CTD and 51 DIC rows. Flagged values remain in the
  database with their codes; nothing is deleted.

## `cruise_key` is the cruise's designated month, resolved by date span

`YYYY-MM` in `cruise_key` was each cast's or tow's *own* calendar month. A CalCOFI cruise
routinely straddles a month boundary (5508BD ran 7 Aug – 25 Sep 1955; 184 of the 664 bottle
cruises span two months) and the neighbouring month is usually a real cruise of the same ship,
so the shorn-off casts landed on the wrong cruise with no FK ever failing: v2026.08.14 released 664
source bottle cruises as **799** keys, with 5,941 of 35,644 casts on a key their own source
disagrees with. Seven other ingests keyed tows the same way.

- The ichthyo ingest stamps every reference cruise's observed `date_min`/`date_max` (new columns on
  `cruise`); every other ingest resolves span containment first (same ship, ± 3 d — no two cruises
  of one ship overlap), then the source's own designation (bottle `Cruise` = YYYYMM), then the
  event month. Bottle: 799 → **657** keys; 5508BD is 34 casts and 5509BD 22, as in the source.
- The reference wins when sources disagree on a designation (ichthyo calls the 9 Feb – 29 Mar 1984
  Jordan cruise 8403, the bottle database 8402); the bottle notebook reports those cases.
- Second-order bug fixed on the way: the bottle CSV reader typed the all-digit `Cruise` column as
  DOUBLE (`'195508.0'`), which silently defeated the designation step on the first attempt.

## Depth is a coordinate, and it is now bounded

The previous release contained a CTD "cast" with scans at **14,671 m** over a 101 m seafloor — a
fluorometer test dip (`0010_001d`) from the `db-csvs/orig/` folder of the 2000-10 New Horizon
archive, which the tier classifier matched by substring. Its 17,964 dbar `pressure` value had been
deleted by the declared bound; the depth derived from it had not, because bounds apply to values,
not coordinates.

- `sample.seafloor_depth_m` (new column): bilinear GEBCO 2025 depth at every sample position
  (positive down, 0 on land, NULL outside the raster — 99.5 % of samples have one).
- Release gates: a depth beyond 6,500 m (the `pressure` ceiling) or NaN/negative fails the
  release (0 violations); samples deeper than the deepest GEBCO cell within one cell of their
  position + 10 m are reported and ratcheted (`DEPTH_SEAFLOOR_OVER_MAX = 694`, only ever down) —
  all but the test cast are 1949–1975 casts and tows on slopes and canyons with minute-rounded
  positions, so the measurement is fine and the place is imprecise. Never deleted.
- The CTD ingest excludes superseded `orig*`/`uncorrected/` exports (every cast in them is also in
  the top-level file, except that test dip) but keeps `separate_runs/` (20-1104SH's casts 031–036
  exist nowhere else).

## Two calcofi.org archives arrived with casts nobody can place

The 19-9604JD and 19-9608NH FinalQC archives, fetched from calcofi.org for the first time, carry
9,225 "RATHBURN CORE STN" scans with `-99` positions and the station *name* in the line/station
columns. They cannot enter `sample`/`obs`; the ingest now lists and drops them under a 0.2 %
ratchet instead of failing (Q27 asks whether coordinates exist). R's default 60 s download timeout,
which truncated every ~30 MB calcofi.org fetch at 15–25 MB, is now one hour.

**Packages:** calcofi4db 3.20.1, calcofi4r 1.9.0, calcofi4py 0.3.7. **Consumers rebuilt:**
db-viz-station, ctd-transects (both had a broken DuckDB installer step, `| sh` → `| bash`),
db-viz-hex, h3t API, db-viz-cruise, ERDDAP, db-query, ctd-qaqc, and ctd-viz — whose `prep_db.R`
had needed the retired `ctd_cast`/`ctd_thin`/`ctd_summary` parquet since the core consolidation
and had served a 2026-05-15 database for three releases; it now builds from `sample`/`obs`.
**Open:** ERDDAP `flag_values`/`flag_meanings` on `measurement_qual`; netCDF `*_qc` companions.

# v2026.08.14

## CDFW Dungeness crab megalopae enter the release

Held out since 2026-07-30 behind `in_release: false` while permission was open; CDFW confirmed
publication (CC BY 4.0, Laura Rogers-Bennett primary provider, CDFW citable custodian), so
`cdfw_dungeness-crab` is the 16th dataset — 310 sorted samples and a 2,011-sample sorting log,
with the sorters credited in the citation ("a record of looking, not just of finding"). Its two
staged measurement types moved into the shared registry; its 14 orphan cruises are exempted as an
inventory grain rather than allowed.

## Phytoplankton regions have real geometry, derived not invented

The four Venrick pooling regions are now polygons derived from the station-membership list
(`+proj=calcofi` places all 34 stations; convex hulls were measured and rejected), which resolves
phytoplankton Q01. Four taxa the join had missed now resolve.

## Vernacular names, dataset display metadata, and a readable promotion

- `common_name` reached the release only from a dataset's own vocabulary — 1,208 of 2,125 taxa
  (57 %) had none. WoRMS returns an unordered bag of vernaculars with no preferred flag, so names
  are chosen only when unambiguous (43 picked); *Dungeness crab* is the worked example.
- Dataset display metadata (name, short name, description, links) is authored once in each
  ingest's front-matter; `metadata/dataset.csv` is deprecated.
- Promotion (`latest.txt`) is now gated on a *readable* release: `check_release_complete()`
  requires `catalog.json`/`metadata.json`/`relationships.json`, and the pointer is read through
  the authenticated API rather than the CDN, after 2026-08-14 promoted a release with no catalog.
- The workflows index build fails on a dead or non-URL `link_data_source`; `swfsc_ichthyo` had
  pointed at a 404 for months.

**Rows:** `obs` 26.45 M → 25.62 M and `obs_ctd_full` 274.9 M → 259.3 M as the CTD archive moved
off Google Drive to local scratch and the extraction completeness check began comparing member
counts (a Drive placeholder reads as an empty file with no error). **Packages:** calcofi4db
3.15.0–3.19.0, calcofi4r 1.7.0 (a time-series gap is drawn as a gap, not a measured zero).

# v2026.08.11

## Ungridded observations are released

Observations whose position resolves no CalCOFI grid cell (transits, historical stations outside
the modern pattern) now reach `obs` with `grid_key` NULL, across all 14 ingests, and
`check_ungridded_obs()` reports them per dataset; each dataset carries a provider question asking
whether they are genuinely off-grid or coordinate errors.

## A position is a pair

CUFES samples were positioned at the segment *start* with the end coordinate resolved from a
different source; the sample position is now the segment midpoint and both coordinates come from
one source (calcofi4db 3.16.1 `append_obs()`). `obs_mets_full` gains the NaN-position guard that
`obs` already had (53 rows).

## The release refuses to re-cut the version consumers are reading

v2026.08.10 was republished under the same tag on 2026-08-11, failed `test_release`, and promotion
was correctly withheld — but `latest.txt` already pointed at the overwritten path, so consumers
read unverified data. `release_database.qmd` now stops if `release_version` equals the promoted
version unless `CALCOFI_ALLOW_REPUBLISH=true`.

**Packages:** calcofi4db 3.13.1 (NaN/Inf coordinates → NULL), 3.14.0 (line/station ↔ lon/lat).

# v2026.08.10

## Ten CTD cruises are back

v2026.08.08 lost every observation of ten cruises while keeping their casts, and no FK check could
see it: the CTD ingest extracted archives into a Google Drive folder, Drive evicted files to
cloud-only placeholders mid-sync, and `read_csv()` returned a 0-row tibble with no error — while
the Drive-minted ` 2.csv` conflict copies broke the cast-direction parse. `check_cruise_coverage()`
(calcofi4db 3.12.0) now fails a release on a cruise that leaves `obs` but keeps its casts; 142
cruises restored (`obs_ctd_full` +13.7 M rows).

## METS longitudes have their sign

The unsigned `Longitude_W` was released as positive (125.8 °W read as 124.9 °E in the measured
coverage); it is negated, answering mets_20. The orphan-cruise ratchet tightened 5 → 1.

## The pipeline stops invalidating itself

`release_database` had declared the whole `data/releases` directory as its output, so
`test_release` writing `test_results.json` beside it made the release permanently outdated and
every later `tar_make()` re-froze and re-uploaded an already-promoted release. It now declares a
deterministic `_release_stamp.json`; `check_nested_outputs()` refuses any directory output.

**Packages:** calcofi4db 3.12.0, 3.13.0; calcofi4r 1.6.0 (seafloor sampled along the transect
track, not at stations).

# v2026.08.08

## Declared bounds are enforced, and 31k impossible values leave

`valid_min`/`valid_max` in `metadata/measurement_type.csv` had been emitted as netCDF attributes
and shown on the schema site for months while nothing compared a value to them. v2026.08.07
shipped ~31k impossible CTD values (pH to −10, `oxygen_ml_l_1` to −79.5, `temperature_ave` to
−47.6) — the fallout of METS erasing curated bounds from the shared registry on its write-back.
`check_measurement_bounds()` now runs per dataset at ingest and across `obs` *and* the
supplemental tables at release; `out_of_range` fails the release, `undeclared` is ratcheted
(73 → 30 of 98 (dataset, type) pairs declared a bound at this release). Enforcement is a separate
`drop_out_of_bounds()` so a bound must be agreed before it deletes.

## Two-sensor averages are repaired, not averaged with −99

`TempAve` was averaged with the −99 missing marker when one sensor failed (Q21, cruise 2607SH);
each sensor is validated individually and the repair generalised to every two-sensor average.
Q22 records the surface-soak artifact.

**Rows:** `obs` 26.27 M → 25.39 M, `obs_ctd_full` 274.9 M → 261.1 M (the impossible values).
**Packages:** calcofi4db 3.10.0 (`declare_measurement_bounds()`), 3.11.0 (no directory outputs).

# v2026.08.07

## The Wilkinson CTD archive and three data stages

JRW's Shared-Drive `_CTDFinalDB` archives are ingested alongside calcofi.org's, adding 45 gap
cruises; `data_stage` splits into `final`, `preliminary_with_bottle` and
`preliminary_without_bottle` (the sensor-only tier reaches the release with no salinity or oxygen
corrections). `obs_ctd_full` 212.4 M → 274.9 M rows; `obs` +6.2 M.

## Taxon authorities are cross-referenced and lineages completed

Birds key `itis:` because WoRMS bird taxonomy lags, but nothing populated `worms_id` for them, so
a consumer joining on `worms_id` matched zero rows for every seabird and marine mammal (92 % of the
Farallon census). `ensure_taxon_xref()` crosswalks TSN ↔ AphiaID by exact id; `taxonomic_status`
is fetched with `status_checked` instead of stamped "accepted"; ancestors are first-class taxa with
rank order from one vocabulary. Four new release gates cover it.

## Coverage is measured, never asserted

`coverage_temporal`/`coverage_spatial` were hand-written in each ingest and seven of fifteen were
wrong at v2026.08.06; `observed_coverage()` now measures both from the assembled core and the
measurement surfaces coordinate bugs the prose hid. Bulk parquet moved outside the repo to
`$CALCOFI_STAGE_DIR`; the JSON sidecars stay tracked in git.

**Packages:** calcofi4db 3.5.0–3.9.3; calcofi4r 1.5.0–1.5.4 (shared transect/climatology/anomaly
functions, summer-anomaly vignette).

# v2026.08.04 – v2026.08.06

Three closely spaced releases while consumer deployment became part of the pipeline: consumers
sync automatically on promotion, `deploy_consumers` is a real target that reports which release
each consumer is *actually* serving (the h3t API held its old database file open across a symlink
flip), ERDDAP deploys from `publish_to-erddap.qmd`, and the public release index is regenerated on
promotion. Spatial layers gained attributes (`spatial` 3,373 → 13,206 features; `spatial_attribute`
40k → 148k). v2026.08.05 dropped 17,187 duplicate/invalid `sample` rows. Four WoRMS/taxonomic-status
gates added (28 → 32).

# v2026.08.03

## All released geometry is tagged EPSG:4326

`ST_Point()` tags `OGC:CRS84` while `ST_Read()` over GeoJSON tags `EPSG:4326`; DuckDB refuses
`ST_Intersects` across the two, so a `sample` → `spatial` join errored outright. Geometry is
normalised immediately before the freeze — and exported locally, because most tables are uploaded
by GCS server-side copy and never pass through the connection (the check passed while the published
`grid.parquet` stayed `OGC:CRS84`). `_spatial`/`_spatial_attr` become `spatial`/`spatial_attribute`
with a real `spatial_key`. Five spatial gates added (23 → 28). Partitioned uploads use `rsync`, so a
retry resumes; full-scan parquet is clustered by cast. Rows unchanged; 2.19 → 2.16 GB.

# v2026.08.02

## A full rebuild on the core-only model

Every dataset's core projection SQL moved out of calcofi4db into the ingest notebook that owns it
(calcofi4db 3.2.0 deleted the `switch(dataset_key, …)` arms — the release had re-derived the core
from its own inline copy and the two copies drifted, each divergence a silent data error).
`obs_mets_full` and `taxon` are catalogued; spatial tables renamed. `obs` 18.7 M → 20.1 M.

# v2026.07.30

## Four new datasets, the CTD QA/QC engine, and generic publishing

- **Datasets 12 → 15:** CCE-LTER euphausiids, CCE-LTER picoplankton/bacteria, SIO mesopelagic
  fish, and the METS underway series (`obs_mets_full`, 19.9 M rows). CDFW Dungeness crab is
  ingested but held out of the release behind a new `in_release: false` flag pending permission.
- **CTD QA/QC engine:** a declarative rule registry (`metadata/qc_rules/`), climatology-anomaly,
  seafloor-bathymetry and full-resolution profile rules, a Findings report with an input-fingerprint
  fast path, and a generated QA/QC protocol document.
- **Publishing:** one dataset-agnostic `publish_to-netcdf` + `publish_to-erddap` for every
  dataset; whole-dataset CF NetCDF to `calcofi-files-public`; `storage.calcofi.io` browsing.
- **Registries:** the hydro-master Access database reconciled against the release; a
  write-round-trip bug that let nine ingests corrupt `measurement_type.csv` with literal `"NA"`
  fixed; `-99` sentinels stripped from CTD; `data_stage` on `sample`; one question registry
  convention (`questions.csv`, `read_questions()`).

**Packages:** calcofi4db 2.11.0 → 3.4.0; calcofi4r 1.4.0–1.4.3 (non-blocking usage analytics).

# v2026.07.17

Serving-layer release, no row change: thinned CTD served as CF Profile NetCDF on ERDDAP, profiles
keyed by station occupation (`ord_occ`) rather than per scan; `tow_type` (net gear) promoted onto
the core `sample` table (calcofi4db 2.10.0); the station portal refresh repointed to
`CalCOFI/db-viz-station`.

# v2026.07.16

## One taxonomy

Eight per-dataset taxon tables (`species`, `taxa_rank`, `phyto_taxon`, `zoodb_taxon`,
`zooscan_taxon`, `bird_mammal_species`, `bird_mammal_behavior`, `obs_freq`) are replaced by
`taxon` (`worms:`/`itis:` keys), `dataset_taxon` (per-dataset crosswalk) and `taxon_group`, and
`obs_freq` becomes `obs_attribute` (size/stage frequencies + behaviour). 22 → 17 tables.
**Consumers:** the consumer contract rekeyed from `species_id` to `taxon_key`.

# v2026.07.15

## The consolidated core model

The ~40 per-dataset triples (`{dataset}_sample` / `_measurement` / `_summary`) collapse into
`sample` (one row per sampling event, adjacency list via `parent_sample_key`), `obs` (one scalar
per row, `realm` env|bio), `sample_measurement` (event-level effort) and the supplemental
`obs_ctd_full` (full-resolution CTD scans, ~216 M rows, opt-in). Per-dataset tables survive as
compat views. Namespaced `sample_key` = `dataset_key:sample_type:id`; `hex_id` (H3 res 10) on
`obs`. `obs_ctd_full` complete for the first time.

# v2026.06.26

CCE-LTER ZooDB holoplankton and ZooScan PRPOOS ingested with reproducible acquisition scripts;
`measurement_type` → dataset membership derived rather than asserted.

# v2026.06.07 – v2026.06.08

Phytoplankton (Venrick, region-pooled) added; 44 tables; full ingest + release re-run with
refreshed outputs, DB and PMTiles.

# v2026.05.14 – v2026.05.20

`ctd_thin` introduced as the headline CTD series (one direction, canonical types, 10 m grid +
inflections + bottle depths); schema browser site and the `test_release` → promote pipeline with
`test_results.json`; ERD and `metadata.json` sidecars from v2026.05.19.

# v2026.04.02 – v2026.04.08

Invertebrates folded into ichthyo; spatial tables consolidated and uploaded to GCS; pipeline
optimised with VIEWs and GCS server-side copy (60+ min → ~4 min); `inverts` → `invert`,
`dic_measurement_summary` → `dic_summary`.

# v2026.03.14 – v2026.03.25

First releases on the versioned GCS layout (`ducklake/releases/{version}/`), `relationships.json`
sidecar from v2026.03.14; bottle, CTD, DIC and ichthyo as per-dataset tables.

# v2026.02 (2026-02-05)

First frozen release: 17 tables, 13.4 M rows, 81 MB — ichthyo merged with bottle.
