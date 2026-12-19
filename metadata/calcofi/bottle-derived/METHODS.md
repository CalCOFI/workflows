# Methods: calcofi_bottle-derived

How the data in `calcofi_bottle-derived` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

Rasmus Swalethorp (CalCOFI-SIO) asked for values derived from the bottle database to live in a dataset of their own, back-calculated to the beginning of the record (2026-10-19), after Nastassia Patin asked for spice at each bottle depth. The rule is one tested function in the calcofi4db R package (bottle_spice_sigma0(), >= 4.27.0), and spice uses the same rule as the CTD derived products, so the two series cannot disagree on a definition. The other bottle-derived values (integrated C14 uptake, integrated chlorophyll) join this dataset once the DECODR source is in hand.

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `abstract`._

**Before you use it:** Computed from each bottle’s own temperature and salinity after the provider’s quality flags are applied, from the start of the record in 1949. The nitracline is where nitrate reaches 1 µmol/L, interpolated between the bracketing bottles. The Bottle Database’s own sigma-theta stays in that dataset beside it.

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `notes_md`._

## How it was collected

**In one line:** Calculated from the oceanographic bottle dataset

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `collection`._

## How it was processed

**Input.** The CalCOFI Bottle Database as the `calcofi_bottle` ingest stages it:
each bottle's temperature (`T_degC`) and practical salinity (`Salnty`) with their
quality codes (`T_qual`, `S_qual`), the bottle's depth (`Depthm`) and its cast's
position. A bottle whose temperature or salinity the provider flags 8 (suspect)
or 9 (missing) gets no derived value; code 6 (data OK but taken from the CTD) and
an empty code are good.

**Pressure.** Sea pressure from the bottle's depth and latitude
(`gsw_p_from_z(-depth, latitude)`).

**Spice** (`spiciness0`, kg m-3): absolute salinity from practical salinity
(`gsw_SA_from_SP`), conservative temperature from in-situ temperature
(`gsw_CT_from_t`), then spiciness at 0 dbar (`gsw_spiciness0`; McDougall and
Krzysik 2015), by the same function as the CTD derived products
(`ctd_spice()`). Positive is spicy (warm, salty), negative minty. The key is the
same as the CTD series'; filter on `dataset_key` to keep the two apart.

**TEOS-10 sigma-theta** (`sigma_theta_teos10`, kg m-3): potential density
anomaly referenced to 0 dbar, `gsw_sigma0` of the same absolute salinity and
conservative temperature (IOC, SCOR and IAPSO 2010). The bottle database's own
`sigma_theta` was computed by the legacy DECODR software with the earlier
(UNESCO 1983) equation of state and is kept, unchanged, in `calcofi_bottle`;
the two differ by a median of about 0.004 kg m-3. Bottles where they differ by
more than 0.1 kg m-3 are listed for the provider (questions.csv Q03).

**Excluded by the provider's flags.** A value the provider tells us to exclude
is flagged 8 in calcofi_bottle and so enters no derived value: the salinity of
cruise 2021-05-3322, whose published salinity equals its own sigma-theta
(calcofi_bottle Q13, answered 2026-11-01; this dataset's Q03), and four
2020-07-33P4 bottle salinities (calcofi_bottle Q13 and Q17).

**Nitracline depth** (m, per bottle cast, `nitracline_depth` in
`sample_measurement` on the cast's sample): the depth at which nitrate reaches
1 umol/L, interpolated linearly between the bottle above and the bottle below
(Rasmus Swalethorp, 2026-09-24, the CTD team's bottle-era rule, D_NClineDepth.m);
a cast whose shallowest bottle is already at 1 umol/L counts only when that
bottle is within 20 m of the surface and the cast has three or more bottles; a
cast whose nitrate never reaches 1 umol/L has none. A nitrate flagged 8 or 9 is
dropped first. The CTD-derived dataset publishes the same key from the CTD's
fitted nitrate estimate; filter by dataset_key.

Every rule is a function in calcofi4db (`bottle_spice_sigma0()`, which calls
`ctd_spice()`) with unit tests that compare it to the Gibbs SeaWater toolbox
directly.

**References.** McDougall, T. J. and O. A. Krzysik (2015), Spiciness, J. Mar.
Res. 73, 141-152, doi:10.1357/002224015816665589. IOC, SCOR and IAPSO (2010),
The international thermodynamic equation of seawater - 2010 (TEOS-10), IOC
Manuals and Guides 56. McDougall, T. J. and P. M. Barker (2011), Getting started
with TEOS-10 and the Gibbs Seawater (GSW) Oceanographic Toolbox, SCOR/IAPSO
WG127. Kelley, D., C. Richards and WG127 (2023), gsw: Gibbs Sea Water Functions,
R package.

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `methods_md`._

**Analysis:** TEOS-10 for spiciness and density; nitracline interpolated between bottles

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `analysis`._

**Analysed by:** CalCOFI

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `analysis_org`._

## Quality control and flags

_To be written by the data provider._

## What this download leaves out

_To be written by the data provider._

## Changes over time

_To be written by the data provider._

## Who to ask

Contact: rswalethorp@ucsd.edu

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `contact`._

Creators: Rasmus Swalethorp (UCSD SIO)

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `creators`._

## References

How the provider asks this dataset to be cited: CalCOFI. (2026). Oceanographic bottle dataset: derived products (from the CalCOFI Bottle Database 194903-202105). CalCOFI.io. https://calcofi.io/workflows/ingest_calcofi_bottle-derived.html

_Source: `metadata/calcofi/bottle-derived/dataset_meta.yml`, `citation_main`._
