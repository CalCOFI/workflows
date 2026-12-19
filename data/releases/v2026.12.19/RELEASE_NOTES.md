# CalCOFI integrated database release v2026.12.19

**Release date:** 2026-12-19 · **promoted** (`latest.txt`)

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

## Contents (generated)

| table | rows | |
|---|---:|---|
| `climatology` | 1,922,529 | partitioned |
| `cruise` | 869 |  |
| `dataset` | 21 |  |
| `dataset_taxon` | 2,093 |  |
| `fish` | 10,856 |  |
| `grid` | 225 |  |
| `grid_crosswalk` | 673 |  |
| `ichthyo_net` | 76,777 |  |
| `isopycnal` | 713,637 |  |
| `lookup` | 26 |  |
| `measurement_type` | 352 |  |
| `obs` | 33,130,120 | deprecated → `obs_bio`, `obs_env` (objects removed in next) |
| `obs_attribute` | 574,756 |  |
| `obs_bio` | 3,219,190 |  |
| `obs_env` | 29,910,930 | partitioned |
| `region` | 4 |  |
| `sample` | 1,465,047 |  |
| `sample_measurement` | 1,815,554 |  |
| `sample_spatial` | 2,287,399 |  |
| `sample_track` | 7,481 |  |
| `ship` | 48 |  |
| `spatial` | 3,395 |  |
| `spatial_attribute` | 37,968 |  |
| `taxon` | 2,818 |  |
| `taxon_group` | 490 |  |
| `obs_bottle_full` | 11,135,892 | supplemental |
| `obs_ctd_full` | 288,086,546 | supplemental |
| `obs_mets_full` | 21,456,407 | supplemental |
| `sample_root` | 418,088 | supplemental |

**29 tables, 396,280,191 rows, 3.00 GB.**

**Datasets (21):** `calcofi_2022-edna`, `calcofi_bottle`, `calcofi_bottle-derived`, `calcofi_ctd-cast`, `calcofi_ctd-derived`, `calcofi_dic`, `calcofi_mets`, `calcofi_phyllosoma`, `calcofi_phytoplankton`, `cce-lter_euphausiids`, `cce-lter_iron`, `cce-lter_picoplankton-bacteria`, `cce-lter_zoodb`, `cce-lter_zooscan`, `cdfw_dungeness-crab`, `farallon_bird-mammal`, `sccoos_ifcb-ctd`, `sio_mesopelagic-fish`, `sio_pic-zooplankton`, `swfsc_cufes`, `swfsc_ichthyo`

**Validation:** 206 pass / 0 fail / 4 skip (consumer-contract suite, 2026-12-19T21:54:01Z).

**Software:** calcofi4db 4.47.0, calcofi4r 1.35.1.

## How to cite

> CalCOFI (2026). CalCOFI Integrated Database, release v2026.12.19 [Data set]. Scripps Institution of Oceanography, NOAA Fisheries, and California Department of Fish and Wildlife. https://calcofi.io/db-schema/?v=v2026.12.19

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
- `sio_mesopelagic-fish` — Koslow, J. Anthony (2016). CalCOFI Trawl Data. In California Cooperative Oceanic Fisheries Investigations (CalCOFI): Acoustic and Trawl Data. UC San Diego Library Digital Collections. https://doi.org/10.6075/J0BZ64DH
 · CC-BY-4.0
- `sio_pic-zooplankton` — *citation pending* · *license pending*
- `swfsc_cufes` — Southwest Fisheries Science Center, 2026: Continuous Underway Fish-Egg Sampler (CUFES) Database. NOAA National Centers for Environmental Information, https://www.fisheries.noaa.gov/inport/item/20692. · CC0-1.0
- `swfsc_ichthyo` — Southwest Fisheries Science Center, 2026: CalCOFI Database. NOAA National Centers for Environmental Information, https://www.fisheries.noaa.gov/inport/item/20691. · CC0-1.0

## Access

```r
con <- calcofi4r::cc_get_db(version = "v2026.12.19")
```
```python
con = calcofi4py.cc_get_db("v2026.12.19")
```
Parquet: `https://storage.googleapis.com/calcofi-db/ducklake/releases/v2026.12.19/parquet/{table}.parquet`; 
full history: [RELEASES.md](https://storage.googleapis.com/calcofi-db/ducklake/releases/RELEASES.md).
