# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

> General R/Quarto/plumber conventions live in the user-level `~/.claude/CLAUDE.md`
> (2-space indent, snake_case, `|>`, roxygen2, `librarian::shelf()` outside
> packages, etc.). This file covers what is specific to the `workflows` repo.
>
> **Rules here, stories in skills.** Each rule below is stated once and names the
> skill under `.claude/skills/` that holds its mechanics, measurements and the
> incident that produced it. Load that skill before working in its area; do not
> re-derive the rule from the code.

## What this repo does

`CalCOFI/workflows` ingests source datasets (zooplankton, ichthyoplankton,
bottle, CTD, DIC, …) into a single integrated CalCOFI database and publishes the
result as Parquet on GCS and as versioned "frozen" DuckLake releases. The heavy
lifting lives in the sibling R package **`calcofi4db`** (`../calcofi4db`); the
notebooks here orchestrate it. `calcofi4r` (`../calcofi4r`) is the user-facing
read package.

Each dataset is one `ingest_{provider}_{dataset}.qmd` Quarto notebook.
`release_database.qmd` is the "caboose" that assembles, validates, freezes, and
uploads the combined release.

Source files sit on Google Drive and rclone to `gs://calcofi-files/`; `targets`
runs each `ingest_*.qmd`, which stages bulk parquet at `$CALCOFI_STAGE_DIR` and
JSON sidecars in `data/parquet/` (both mirrored to `gs://calcofi-db/parquet/`);
`release_database.qmd` assembles those shards in memory, validates, freezes and
uploads `gs://calcofi-db/ducklake/releases/{version}/`.

## The documentation is the compendium — `docs-compendium` skill

- **`../docs` (calcofi.io/docs) is the authoritative description of the system**; this file and
  the skills are the engineering rules for changing it. Start work in an area by reading its
  chapter (the chapter → area table is in the skill), then the skill, then the code.
- **A change that alters what a chapter states updates that chapter in the same change** — the
  prose, `diagrams/*.mmd` + its rendered `.svg`, the caption, the cross-reference — and the
  render is checked. A rule the pipeline enforces is stated with how it is enforced; one nobody
  enforces is stated as intent.
- Prose is authored, facts are generated: never type a number, count, column list, status or
  version into a chapter; surface it through `libs/pre-render.R`'s snapshot under `data/`.
- Every figure and table is numbered, captioned (`{#fig-…}`, `{#tbl-…}` / `tbl-cap`) and
  referenced from the prose; citations are BibTeX keys in `refs/*.bib`, never pasted text.
- The book is a release consumer: `scripts/deploy_consumers.sh` re-renders it after
  `latest.txt` is promoted; a stale version on the site means that step was skipped.

## Commands

The pipeline is the source of truth — prefer running notebooks through `targets`
(which renders the `.qmd` and tracks dependencies) over rendering by hand.

```r
# from the workflows/ directory
Rscript -e 'targets::tar_unblock_process()'            # clear a locked db process

# install/update the engine packages (sibling repos, not on CRAN)
Rscript -e 'remotes::install_github("calcofi/calcofi4db"); remotes::install_github("calcofi/calcofi4r")'

# regenerate the calcofi.io/workflows landing index after adding/removing a notebook
Rscript scripts/build_workflows_index.R
```

## Pipeline rules — `pipeline-targets` skill

- `_targets.R` calls `calcofi4db::build_targets_list()`, which discovers targets
  and dependencies from the `calcofi:` YAML block of every `*.qmd`. Add a dataset
  by adding a notebook with that block; never hand-edit the targets list. Use
  `exclude =` in `_targets.R` to drop a target temporarily.
- **A target's `output:` is a single file that target alone writes, never a
  directory.** `check_nested_outputs()` fails the build otherwise. When a target
  looks permanently outdated, ask what else writes inside its declared output.
- **Editing a `.qmd` does not outdate its target.** `tar_invalidate()` first, and
  confirm the render happened by `_output/*.html` mtime, never by exit code or
  an unchanged hash.
- `tar_make()` / `tar_invalidate()` take tidyselect, not a string. From a loop or
  an `Rscript`, substitute the value:
  `eval(bquote(targets::tar_make(names = tidyselect::all_of(.(tgt)))))`; name the
  variable `tgt` (never `t`, `c`, `df`, `data`); invalidate only
  `intersect(tgts, targets::tar_meta()$name)` because a never-run target errors.
- There is no test suite or linter here; correctness is the `/validate-ingest`
  checks and the validation chunks in `release_database.qmd`.
- There is **no Working DuckLake** and no ingest calls `finalize_ingest()`; every
  data ingest ends with `write_parquet_outputs()` + `build_metadata_json()` +
  `sync_to_gcs()`. `README_PLAN.qmd` describes design intent, not what is built.
- `in_release: false` in a `calcofi:` block stages an ingest without releasing it
  (`release_excluded_datasets()` is the single source of truth). New measurement
  types and GCS uploads do not follow automatically; handle them in the notebook.
- **Bulk inputs and outputs live under `cc_stage_dir()`** (default
  `~/_big/calcofi`), never in Google Drive or the git tree. Never unzip into
  Drive: it evicts files to empty placeholders and mints conflict copies.
- Open DuckDB only via `calcofi4db::get_duckdb_con()`; never `UPDATE` or index a
  table holding a CRS-tagged `geom`.
- **`mermaid-format: png` stays disabled** in `_quarto.yml`; headless Chrome hangs
  renders indefinitely. If a render hangs, check parentage, `kill -9`, then clear
  the targets lock and the orphaned `rmd.R`.
- **EDI (PASTA) refuses anonymous calls since 2026-07-30.** Every EDI acquisition goes
  through `libs/download_edi.R`, which swaps the access key in
  `~/.config/calcofi/edi_access_key.txt` (or `EDI_ACCESS_KEY`) for a session token carried
  in a cookie; the key never goes in a URL, a log, a notebook or git (README 'EDI access key').
- Notebook chunks use `cat()` not `message()`, one `datatable()` call per
  preview, and `----`-suffixed section headings in long chunks.

## Leave no leftovers — `scripts/leftovers.sh`

- **Start and end every session by listing leftovers on both machines**:
  `bash scripts/leftovers.sh` here and `ssh laptop 'bash -s' < scripts/leftovers.sh` (or
  `ssh macmini …`) there. It lists uncommitted edits, worktrees, local branches not in
  `origin/main`, unpushed commits and tmux sessions; it removes nothing.
- **Before finishing, clean up what this session made**: remove its worktrees once their PR is
  merged or closed (`git worktree remove`, after saving any diff), delete merged branches, and close
  the tmux windows its jobs ran in. A finished job leaves only its log and its `.done` marker.
- **A checkout whose PR has merged goes back to `main`**, in every repo on both machines, whoever
  opened it: when the tree is clean and the branch has nothing beyond the merged PR, `git checkout
  main && git pull` and delete the branch (`leftovers.sh` marks these `PR MERGED`). A preview or build
  worktree holds a detached HEAD, never `main`, so the main checkout can always take it.
- **Never remove what another session or person owns**: a worktree a live tmux session sits in,
  unpushed commits, uncommitted edits. Report them to Ben with what they hold, instead.
- Name a worktree for its branch, beside the repo (`../workflows-<branch>`), never under `.claude/`
  or a `_big` scratch folder, so `git worktree list` shows them all.

## Release rules — `release-run` skill

- **A release-content change is applied, not prepared.** It is done when a promoted release carries
  it, not when it merges. In the same piece of work: re-render the ingest that produces it, show the
  staged shard holds it (`Rscript scripts/check_staged_shards.R` exits 0), and cut the release that
  day. One version per Pacific date: a change that misses today's goes out in tomorrow's, named by
  its date. `# Unreleased` in `RELEASES.md` is the list of what is merged but not yet released, and
  every entry in it must already be in the staged bytes. Never tell anyone a change "takes effect in
  the next release" without naming that version and having queued it. A change that must wait (a
  provider's answer, a promise made to someone) does not sit merged: revert it out of `main` and
  re-apply it (revert the revert) when it can go out.
- **A release is built once and tested where it sits.** Nothing reads
  `releases/<version>/` until `latest.txt` names it; the shared files (`stac/`,
  `versions.json`, `RELEASES.md`) are published only after promotion. Run staging
  first only when the release code itself changed.
- **A staging run is a staging run everywhere.** Set
  `CALCOFI_RELEASE_PREFIX=ducklake-staging/releases` **and**
  `CALCOFI_TABLES_PREFIX=ducklake-staging/tables`; before it,
  `grep -n '"ducklake/releases' *.qmd` shows only `Sys.getenv()` defaults; after
  it, the real prefix has no object for that version and
  `data/releases-staging/<version>/test_results.json` exists.
- `latest.txt` is promoted only after `test_release.qmd`'s consumer-contract
  query suite **and the client packages' README examples** pass: `calcofi4r`'s
  `README.Rmd` is knit and `calcofi4py`'s `README.md` blocks are executed against
  the candidate (`CALCOFI_RELEASE_VERSION` + `CALCOFI_RELEASE_PREFIX`), from the
  sibling checkouts, so pull them first. The same gate runs one set of tests on
  every public dataset (`test_release_datasets()`) and the unit tests of all five
  repos (`run_test_suites()`): a red unit test in any of them blocks a release.
- **`RELEASES.md` is the database's NEWS file.** Every change that alters release
  content adds to `# Unreleased` in the same commit; `promote_unreleased()` stops
  the release without a section for the version. Notes are re-rendered any time
  with `Rscript scripts/publish_release_notes.R`.
- **Anything `release_database.qmd` rebuilds in `con_wdl` must appear in both
  `core_single` and the `gcs_prefix = NA` list.** Most tables upload by GCS
  server-side copy and never pass through the connection; the published bytes are
  the only thing worth asserting on.
- All released geometry is tagged `EPSG:4326` at release; normalize both sides of
  a spatial join in a consumer.
- `NaN` is not `NULL` and survives `IS NOT NULL`; test `isnan()` / `isinf()` on
  coordinates.
- **Depth is a coordinate.** `check_depth_bounds()` (NaN, negative, above
  `CC_DEPTH_MAX_M` = 6,500 m) fails the release; `check_depth_vs_seafloor()` is a
  report and a ratchet, never a delete; `seafloor_depth_m` is stamped on `sample`.
- **Coverage is measured, never asserted.** Do not add `coverage_temporal` /
  `coverage_spatial` to a `dataset_meta` block; `observed_coverage()` measures
  them at release (the one exception, `calcofi_phytoplankton`, is commented).

## Data model — `core-model` skill

- An ingest's bulk `.parquet` stages at `dir_stage` (outside the repo); the JSON
  sidecars `manifest.json` / `metadata.json` / `relationships.json` stay in
  `data/parquet/{provider}_{dataset}/` (`dir_parquet`) and are tracked in git.
- **Each dataset's projection into the core family (`sample`, `obs`,
  `obs_attribute`, `sample_measurement`, `obs_ctd_full`) lives in its own
  notebook's "Emit Core Tables" section.** `calcofi4db` holds only generic shapes
  (`append_*()`, `sample_arm_self()`, `compat_*_sql()`, `ns_key()`); never
  reintroduce a `switch(dataset_key, …)` arm there.
- **`obs_bio` + `obs_env` are what the release publishes; `obs` is a catalog
  view** (`catalog.json` `views.obs`). `check_obs_pair_parity()` must pass. Do not
  rename `value`, `root_id` or `hex7`; append columns. A catalog view carries a
  `{{table}}` token, never a path.
- Every `sample_key` is `dataset_key:sample_type:id`; `grid_key` / `cruise_key`
  stay denormalized on `obs`; `hex_id` is H3 res 10 on `obs`, aggregate with
  `h3_cell_to_parent()`; `geom` lives on `sample`, never on `obs`.
- **A `grid_key` is the cell a position falls in, never a name carried over.**
  The grid is one cell per official station beside the previous cells kept as
  they were (`calcofi4r::cc_grid`, built by `cc_grid_build()`);
  `assign_grid_key()` and `cc_grid_key()` are the one rule
  (planar intersects; on a shared edge the key that sorts first);
  `check_grid_key_assignment()` stops a release whose keys were staged against
  another grid, and a key from a release through v2026.10.01 maps through
  `grid_crosswalk`, never by name.
- `*_id` = integer key, `*_key` = string natural key, `*_seq` = sequence; a
  character identifier is `_key`. Measurements are tidy long
  (`measurement_type` / `measurement_value` / `measurement_qual`); records lacking
  a cast FK use `match_by_site_datetime()` then `match_nearest_by_depth()`.
- **`measurement_qual` is each dataset's own vocabulary, uninterpreted**
  (`metadata/measurement_qual.csv`); a flag reaches a user only if the consumer
  applies `cc_qual_ok_sql()` / `qual_ok_sql()` / `qualOkSQL()`.
- **A provider's quality flag outranks a physical bound.** A value its provider
  flags questionable or bad (CTD 8/9, a `flag_overrides.csv` row)
  never enters anything we derive — an average, a climatology, an anomaly, a
  published statistic; a bound is only a sentinel guard, never the test of
  "valid". CTD sensor pairs are rebuilt with `combine_sensor_pair_sql()` (Rasmus,
  2026-09-09) after the flag overrides, never taken from the file's own average; a
  corrected series carries its sensor's flag; the ingest asserts no average
  includes a flagged sensor (`measurement-bounds` skill).
- **A data fix is diffed against the release before it is re-staged**: per
  `measurement_type`, rows changed / filled / removed and the largest change, for
  every series the fix can touch — a dry run that leaves a series out of its
  breakdown is not a dry run (`measurement-bounds` skill).
- **One `climatology` table for every anomaly** (`build_climatology()`:
  1993–2013, dataset × station (`site_key`, with `grid_key` as the station's
  modal cell) × the cruise's month × 10 m bin × type, ≥ 5 cruises in the release).
  Per-cast types ride in it with `depth_bin` NULL; the seasonal baseline is the
  `season_*` columns by cruise quarter, and a NULL `clim_mean` means "no monthly
  baseline". Pass an explicit color ramp, Plotly's `"RdBu"` runs blue → red.

## Cruise keys and provider ids — `cruise-key` skill

- **`cruise_key` is `YYYY-MM-NODC` with the month SWFSC designates for the
  cruise, never the event month.** Key events with `resolve_cruise_key()` (span
  containment, then the source's own designation, then the month, recorded in
  `cruise_key_method`); the ichthyo reference wins when sources disagree; never
  drop a source cruise column as "derivable".
- `create_cruise_key()` runs after ship corrections and refuses a blank or
  malformed `ship_nodc`.
- Provider identifiers are typed columns beside the namespaced keys
  (`cruise.cruise_uuid`, `sample.source_uuid`, `sample.station_uuid` +
  `station_uuid_method`); no `cruise_uuid` on `sample`.
- `complete_cruise_reference()` adds the cruises the SWFSC export lacks, and
  `check_cruise_key_integrity()` is the hard gate with three ratchets that only
  ever go down.

## Metadata registries — `metadata-registries` skill

- `metadata/` holds the single sources of truth: `field_dictionary.csv`
  (authored by `libs/build_field_dictionary.R`, add rows there),
  `measurement_type.csv` (read with `read_measurement_type()`, append with
  `register_measurement_types()`, set fields with
  `declare_measurement_fields()`), `category.csv`, `life_stage.csv`, `gear.csv`,
  `provider.csv`, `license.csv`, `cruise_ship_corrections.csv` (a ship code
  fixed on one source cruise), `distribution.csv` (never delete a row; status
  it), `portal.csv`, `measurement_taxon.csv`, `taxon_override.csv`,
  `relationships_cross.csv`, and per dataset `metadata/{provider}/{dataset}/`
  (`tbls_redefine.csv`, `flds_redefine.csv`, `questions.csv`, `dataset_meta.yml`).
  Generated files (`holdings.csv`, `distribution_observed.json`,
  `taxon_lineage.csv`, `taxon_xref.csv`, `citation_authority.json`) are never
  hand-edited. `dataset.csv` is deprecated.
- **A controlled-vocabulary id (`nerc_p01`, `nerc_s11`, `nerc_l22`, `dwc_term`)
  is filled only on an exact match**; an empty cell means "no concept says exactly
  this", never "not looked at".
- **Every ingest that emits measurements calls `check_measurement_bounds()` and
  resolves every non-`ok` row** by `declare_measurement_bounds()` or a `proposed`
  question; never invent a bound or set one to the observed range
  (`measurement-bounds` skill).
- `questions.csv`: `id` is the global key, `label` (`Q15`) the display form;
  `status` ∈ open | proposed | answered | wontfix, `priority` ∈ blocker | high |
  normal | low; `proposed` carries a `proposed_answer`. Read with
  `read_questions()`, render with `questions_datatable()`. The provider Sheets
  sync only through the calcofi-admin service account.
- The descriptive half of `calcofi.dataset_meta` lives in `dataset_meta.yml`, the
  structural keys in the notebook YAML; `check_dataset_meta_split()` enforces it.
- **`provider` is the organization curating the data**, registered in
  `provider.csv`; a `link_*` field holds an `http(s)` URL or is empty.
- **Never `write_csv()` a registry without `na = ""`**; use the registry helpers.

## Taxa — `taxon-reference` skill

- The ingest declares its vocabulary with `append_dataset_taxon()`, then
  `ensure_taxon_xref()` → `ensure_taxon_lineage()` → `resolve_dataset_taxon()` →
  the builders → `check_dataset_taxon()`. There are no per-dataset arms in
  `calcofi4db`.
- A source name keys its accepted rank: verbatim in `species`, an unknown species of a named
  genus keys the accepted genus, two genera key their lowest common ancestor, and a code left
  at class level is allowlisted one at a time.
- `clean_taxon_name()` output is the lookup query, never `ds_taxa_code`. Stage
  `measurement_taxon.csv` with `ensure_measurement_taxon()`.
- An override never replaces an id the source supplied; a group label is never a
  `common_name`; assert coverage by rank position, never blanket non-NULL.
- `check_taxon_ids()` fails the release on a dataset-local key outside its
  explicit allowlist.

## Attribution — `attribution` skill

- Every dataset's `citation_main`, `license` and `doi` are checked by
  `check_dataset_citation()` in the index build and the release; `license` must be
  in `metadata/license.csv`; **never invent a license**; a gap is exempt only
  while an open question names the field.
- `source_accessed` is measured at release, never authored. The release cites
  itself (`release_citation()`, `.zenodo.json`, `CITATION.cff`).
- A citation reaches a user only if a consumer shows it; the Explorer is the
  worked example and every attribution column it reads is optional at the UI.

## Reading source files — `ingest-new` skill

- **No value may silently become NA on read.** readr guesses a column's type
  from its first 1,000 rows; a column blank there is guessed logical and every
  later value is dropped with only a warning (the Bottle file lost 607 values
  this way, download audit 2026-12). Every read of a provider or reference
  file either sets `col_types` or passes `guess_max = Inf`, and stops when
  `problems()` is not empty. `calcofi4db::read_csv_files()` does both; a
  notebook that reads its own files owes the same.
- Identifiers (ship codes, station ids, cruise ids) are read as text, so a
  numeric guess can't drop a leading zero.

## Other contracts (each has its skill)

- **Brand** (`brand-contract`): every product wears `calcofi.io/brand/v2/`,
  honours `?theme=` and `?tour=off`, and is checked weekly. Quarto renders get it
  from `libs/brand/quarto_head.html` + `quarto_header.html`.
- **Deploy** (`deploy-consumers`): the per-app refresh after a release is
  promoted, ending with the hosted consumers — db-viz-station, ctd-transects,
  calcofi.io (CalCOFI.github.io) and the docs book — dispatched on GitHub Actions.
  Step 6b fails the script unless calcofi.io shows the promoted version; step 7
  fetches the species and measurement faces whenever the promoted release has a
  key their sidecars lack (`media_due.py`), and only then. `libs/release_content_gaps.R` reports, never gates, the measurement
  keys with no face or why and the datasets with no citation, licence or DOI.
- **Private preview** (`preview-release`): a held dataset (`in_release: false`) reaches its
  provider only through a candidate release in `gs://calcofi-preview` (`scripts/preview_candidate.sh`,
  one root per dataset, run from a checkout `origin/main` contains) and `scripts/build_preview.sh`;
  the decision in the preview's form is folded into the dataset's consent question, the provider's
  Sheet and git by `scripts/pull_preview_consent.R`, and `check_dataset_consent()` stops a public
  release that would carry a dataset without a given consent. Never weaken a public gate for a
  preview: ratchet a held dataset apart (`key_null_max`, `DEPTH_SEAFLOOR_OVER_HELD`) or gate on the bucket.
  The data team's tracker Sheet (`metadata/preview_tracker.yml`) is generated by
  `scripts/sync_preview_tracker.R`, never typed; refresh it after a merge, a build or a consent pull.
- **Publishers** (`publish-template`): every `publish_to-*.qmd` depends on
  `test_release` and publishes content-addressed, as the release does its tables: an
  object's identity is `publish_fingerprint()`'s `content_hash` (data + metadata + the
  pinned `CC_PUBLISH_FORMAT`; never the code or the release version), it lives at
  `publish_object_path()` (`…/{dataset_key}/{hash24}/`), is named for its `since`, and an
  object that exists is never rebuilt, re-uploaded or deleted; bumping `CC_PUBLISH_FORMAT`
  is what republishes. Uploads are opt-in flags; `publish_status.qmd` lists what is due.
- **Release objects** (`release-objects`): released parquet is content-addressed
  under `ducklake/tables/{table}/{hash}/`; never build a
  `releases/{v}/parquet/` path by hand, go through `cc_catalog()` /
  `cc_release_sources()` / `release_sources()`.
- **Bathymetry** (`bathymetry-tiles`): GEBCO 2025 artefacts on
  `gs://calcofi-db/bathymetry/`, described by `gebco_2025.json`; not release
  content.
- **Reference layers** (`reference-layers`): the OSM land mask and the GEBCO
  gazetteer labels are `role = reference` rows of `spatial_layers.csv`, built by
  `ingest_spatial.qmd` into `_spatial/*.pmtiles`; the Explorer draws the ocean
  stack under CARTO's land layers and the mask directly above the Data row.

## The ingest skills loop (`.claude/skills/`, see `RUNBOOK.md`)

```
/explore-dataset {path|url}  →  /generate-metadata {provider} {dataset}
   →  /ingest-new {provider} {dataset}  →  run the notebook
   →  /validate-ingest {provider} {dataset}  →  re-render release_database.qmd
```

Each skill updates the shared tracking artifacts so the loop is
self-documenting; human review happens at every hand-off. Scaffolds come from
`.claude/skills/templates/`.
