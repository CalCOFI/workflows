# Methods: calcofi_ctd-cast

How the data in `calcofi_ctd-cast` were collected and processed, so you know what you are getting. Each section says where its text came from; a section that says _To be written by the data provider._ has not been written yet.

## What was measured

CalCOFI Hydrographic CTD Cast Profile Data contains water-column profiles from CTD (conductivity-temperature-depth) sensor casts taken during California Cooperative Oceanic Fisheries Investigations (CalCOFI) cruises, conducted by the Scripps Institution of Oceanography (SIO), to characterize the vertical structure of ocean conditions at each station. The dataset covers the CalCOFI station grid off Southern and Central California and spans 1990 to ongoing, with cruises conducted quarterly. Each cast records temperature, conductivity and salinity, dissolved oxygen, fluorescence and chlorophyll-a, and nitrate at 1-meter depth resolution. Data are available at three processing levels, raw, preliminary 1-meter-binned, and final 1-meter-binned, with final data passed through CalCOFI's quality control process, including cruise-correction and station-correction using comparisons with bottle sample data. This dataset supports detailed water-column characterization for researchers studying ocean conditions during CalCOFI cruises. It complements the CalCOFI bottle dataset, which provides the discrete water-sample chemistry used to calibrate these CTD sensor profiles, and serves as the calibrated alternative to the NOAA additional CTD dataset.

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `abstract`._

**Before you use it:** The CTD is a Sea-Bird SBE 911plus, surrounded by a rosette of 24 10-liter Niskin bottles. Final 1 m-binned data for 1993–2002 come from the SIO-CalCOFI Technical Group’s own archive (J. Wilkinson), which covers the decade calcofi.org does not publish finals for; 1998 and 2003 onward come from calcofi.org. Where both publish the same cruise, calcofi.org is used. What is left out of the main table (obs) and why: it holds one direction per cast (the downcast, or the upcast where a cast has no downcast) on a thinned depth grid, about 1 depth in 6 (10 m steps plus the depths where the profile bends and the bottle depths), so a profile reads at a glance; every 1 m bin of both directions, and every sensor and correction level (the µmol/kg per-sensor oxygen included), is in the supplemental table obs_ctd_full. Each cast's processing level (final, preliminary with bottle corrections, preliminary sensor-only) is the data_stage column of the sample table. Where the provider's position is blank or -99 (most scans of the 1993-1998 cruises), the cast is placed at its station's planned position from line and station.

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `notes_md`._

## How it was collected

**In one line:** CTD sensor package on a 24-bottle rosette, lowered at each CalCOFI station

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `collection`._

## How it was processed

**Analysis:** Sensor measurements, binned to 1 m

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `analysis`._

**Analysed by:** CalCOFI

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `analysis_org`._

## Quality control and flags

QC flags present: Yes. Per-sensor codes (Temp1Q, Salt1Q, Ox1Q, Ox2Q, etc.): 0/blank=good, 1=use primary sensor, 2=use secondary sensor, 8=questionable, 9=bad/missing.

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `quality_control_md`._

## What this download leaves out

_To be written by the data provider._

## Changes over time

**Update cadence:** Quarterly; ongoing

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `maintenance`._

_To be written by the data provider._

## Who to ask

Contact: rswalethorp@ucsd.edu

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `contact`._

Creators: Rasmus Swalethorp (UCSD SIO)

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `creators`._

## References

- CTD-Rosette cast: <https://wp.calcofi.org/wp/ctd-rosette-cast/>
- CTD / Bottle sampling methods: <https://wp.calcofi.org/wp/data/sampling-info/methods/bottle-sampling-methods/>

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `references`._

How the provider asks this dataset to be cited: Scripps Institution of Oceanography, UC San Diego, 2026. CalCOFI Hydrographic CTD Cast Profile Data. https://calcofi.org/data/oceanographic-data/ctd-cast-files/

_Source: `metadata/calcofi/ctd-cast/dataset_meta.yml`, `citation_main`._
