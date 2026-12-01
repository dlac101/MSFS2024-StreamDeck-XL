# MSFS 2024 Stream Deck XL

A free, aircraft-aware Stream Deck XL cockpit for Microsoft Flight Simulator 2024, built on
[PilotsDeck](https://github.com/Fragtality/PilotsDeck) (MIT). No custom plugin: everything here
is PilotsDeck configuration, Lua scripts and images, delivered as a PilotsDeck profile package (`.ppp`).

The original brief is in [docs/original-plan.md](docs/original-plan.md).

## Status

**Phase 1: four-key proof of concept, core test passed 2026-11-11** (C172 G1000, MSFS 1.9.24.0):
all four keys work in both directions. Restart, controller and disconnected-sim checks are still to run.
See [docs/poc-c172.md](docs/poc-c172.md) and [tests/manual-checklist.md](tests/manual-checklist.md).
PilotsDeck runs on this PC with a locally patched build until
[Fragtality/PilotsDeck#176](https://github.com/Fragtality/PilotsDeck/issues/176) is fixed
([details](docs/installation.md#known-issue-on-this-pc-pilotsdeck-exits-at-startup-worked-around-with-a-patched-build)).

**Phase 2: main page (C172 G1000), profile generated, untested.** Import one file; see [docs/phase2-main-page.md](docs/phase2-main-page.md).
Its Trim and Views pages are filled (untested): [docs/phase2-trim-views.md](docs/phase2-trim-views.md).
Aileron and rudder trim on the Trim page (trim 2,6 to 2,8 and 3,6 to 3,8: left and right keys on the sim's generic trim events, each pair with a horizontal gauge; the TRIM and TRIM DEG readouts are gone, the trim gauge shows the elevator trim; generated, not yet sim-tested): [docs/phase2-trim-views.md](docs/phase2-trim-views.md).
Under More: G1000 PFD and MFD bezel pages and a V-speeds page (untested): [docs/phase2-g1000-vspeeds.md](docs/phase2-g1000-vspeeds.md).
Sim rate page (behind main page 3,7; repaired after the first sim test, not yet sim-tested): 1X (back to 1x in one press, by a Lua script that steps the rate; the script `XL24-SIMRATE.lua` must be copied into the plugin's Scripts folder), SLOWER (one step down), a RATE readout (press one step up, hold a full second one step down) and FASTER (one step up): [docs/phase2-sim-rate.md](docs/phase2-sim-rate.md).
Optional local icon build of the same profile (Guenseli pack, personal use only, never committed; untested): [docs/icons.md](docs/icons.md).
COM1 number pad under More (MORE 1,5; a Lua script sets the frequency; generated, not yet sim-tested; the script must be copied into the plugin's Scripts folder): [docs/phase2-com1-pad.md](docs/phase2-com1-pad.md).
Autopilot page under More (MORE 1,6; GFC 700 mode keys lit from sim state, heading, course, altitude, VS and FLC speed readouts with step keys; generated, not yet sim-tested): [docs/phase3-autopilot.md](docs/phase3-autopilot.md).
Transponder page under More (MORE 1,7; code pad by a Lua script, code and mode readouts, STBY/ON/ALT, IDENT, VFR; generated, not yet sim-tested; the script `XL24-XPDRPAD.lua` must be copied into the plugin's Scripts folder): [docs/phase3-transponder.md](docs/phase3-transponder.md).
Radios page under More (MORE 1,8; NAV1, NAV2 and COM2 readouts that swap on a press, MHz and kHz steps, station idents, COM1/COM2 mic select; generated, not yet sim-tested): [docs/phase3-radios.md](docs/phase3-radios.md).
Systems page under More (MORE 2,2; alternator, avionics bus and standby battery switches, bus volts and amps, interior lights and a dimmer readout, fuel selector, fuel shutoff valve and fuel quantity; generated, not yet sim-tested): [docs/phase3-systems.md](docs/phase3-systems.md).
Trim gauge on the Trim page (trim 3,4; a vertical bar with a pointer and the number; generated, not yet sim-tested): [docs/phase2-trim-views.md](docs/phase2-trim-views.md), design [docs/design-trim-gauge.md](docs/design-trim-gauge.md).
Engine and fuel page under More (MORE 2,3; RPM, fuel flow, oil pressure and temperature, EGT and vacuum readouts, fuel left/right bar gauges, bus volts and battery amps, read only; generated, not yet sim-tested): [docs/phase3-engine-fuel.md](docs/phase3-engine-fuel.md).
**Phase 4: FlyByWire A32NX profile (main, FCU, EFIS and OVHD pages, OVHD > SYSTEMS, and EFIS > RADIO, XPDR and PED), generated, not yet sim-tested** (the A32NX is not installed yet; the script `XL24-A32NX.lua` must be copied into the plugin's Scripts folder): [docs/phase4-a32nx.md](docs/phase4-a32nx.md), [docs/phase4-a32nx-efis.md](docs/phase4-a32nx-efis.md), [docs/phase4-a32nx-overhead.md](docs/phase4-a32nx-overhead.md), [docs/phase4-a32nx-radios.md](docs/phase4-a32nx-radios.md), [docs/phase4-a32nx-pedestal.md](docs/phase4-a32nx-pedestal.md).
Optional local icon build of the A32NX profile (Guenseli pack, personal use only, never committed; untested): [docs/icons.md](docs/icons.md), section 4.
**VisionJet SF50 profile (MSFS 2024 default Cirrus Vision SF50; main page, TRIM, VIEWS (with OUTSIDE), AUTOPILOT, RADIOS, SIM RATE, COM PAD, SYSTEMS and MORE with V-SPEEDS, CHECKLIST, XPDR, ENGINE and ICE/ENV), generated, not yet sim-tested except the two A/T keys (hand-tested 2026-11-26, on the ground and in flight)** (built with the SF50's input event list; its own main page with the autopilot, autothrottle and speed keys; hold to repeat on the step keys, script `XL24-SF50.lua`; pilot, instrument, external and environment camera views on VIEWS and its OUTSIDE page, script `XL24-VIEWS.lua`; map it to the aircraft in the Profile Manager with `microsoft_sf50`): [docs/visionjet-sf50.md](docs/visionjet-sf50.md).
Optional local icon build of the VisionJet profile (Guenseli pack, personal use only, never committed; untested): [docs/icons.md](docs/icons.md), section 5.
**Citation CJ4 profile (MSFS 2024 default Cessna Citation CJ4; main page, TRIM, VIEWS, SIM RATE, CHECKLIST and MORE with V-SPEEDS, COM PAD, AUTOPILOT, XPDR, RADIOS, SYSTEMS, ENGINE, ICE/ENV and LIGHTS), generated, not yet sim-tested** (built without the CJ4's input event list; the display control, cursor control and FMS pages are left for a later unit; hold to repeat by XL24-CJ4.lua and the COM pad's press feedback by XL24-COMPAD.lua with Images/XL24-PadLit.png, which the package holds; the install test shows whether it is copied; until then copy it by hand as [docs/package.md](docs/package.md) says): [docs/cj4.md](docs/cj4.md).
**Boeing 737 MAX 8 profile (MSFS 2024 default Boeing 737 MAX 8; main page round the mode control panel, TRIM, VIEWS, MCP, SIM RATE, PED and LIGHTS), generated, not yet sim-tested** (built from the 737's input event list and three captures of its cockpit controls; hold to repeat by XL24-B737.lua, which writes the MCP knobs' input events; START and CUTOFF act on a long press only): [docs/b737-max8.md](docs/b737-max8.md).
**Citation Longitude profile (MSFS 2024 default Cessna Citation Longitude; main page, TRIM, VIEWS (with OUTSIDE), SIM RATE, CHECKLIST and MORE with GTC, V-SPEEDS, COM PAD, AUTOPILOT, XPDR, RADIOS, SYSTEMS, ENGINE, ICE/ENV and LIGHTS), generated, not yet sim-tested** (built without the Longitude's input event list, from the SDK's standard events and SimVars and the Working Title G3000 H-events; the aircraft is not in the aircraft list yet; hold to repeat by XL24-LONG.lua; GEAR, APU START, APU OFF, AUTO START and AUTO STOP act on a long press only; no search string yet): [docs/longitude.md](docs/longitude.md); research: [docs/longitude-research.md](docs/longitude-research.md).

## Layout

```text
docs/
  original-plan.md      the project brief
  installation.md       this PC's setup, versions, backups, git across accounts
  troubleshooting.md    what to check when a key, script or image doesn't work: plugin states, log messages, MobiFlight module, the patched build
  poc-c172.md           Phase 1 key-by-key setup, kept as a record (the package no longer ships its profile)
  phase2-main-page.md   Phase 2 main page: import, regenerate, key-by-key reference (C172 G1000)
  phase2-trim-views.md  Phase 2 Trim and Views child pages: key-by-key reference (C172 G1000)
  phase2-g1000-vspeeds.md  Phase 2 More, G1000 PFD/MFD bezel and V-speeds pages (C172 G1000)
  phase2-sim-rate.md    Phase 2 Sim rate child page: 1X (Lua script XL24-SIMRATE.lua), SLOWER, RATE and FASTER, key-by-key reference (C172 G1000)
  phase2-com1-pad.md    Phase 2 COM1 pad (MORE > COM PAD): number pad, Lua script, key-by-key reference (C172 G1000)
  phase3-autopilot.md   Phase 3 Autopilot page (MORE > AUTOPILOT, GFC 700): mode keys, readouts, key-by-key reference (C172 G1000)
  phase3-transponder.md Phase 3 Transponder page (MORE > XPDR): code pad, Lua script XL24-XPDRPAD.lua, mode keys, key-by-key reference (C172 G1000)
  phase3-radios.md      Phase 3 Radios page (MORE > RADIOS): NAV1, NAV2, COM2 readouts and steps, idents, mic select, key-by-key reference (C172 G1000)
  phase3-systems.md     Phase 3 Systems page (MORE > SYSTEMS): electrical switches and readouts, interior lights, fuel selector, valve and quantity, key-by-key reference (C172 G1000)
  phase3-engine-fuel.md Phase 3 Engine and fuel page (MORE > ENGINE): EIS readouts and fuel gauges, key-by-key reference (C172 G1000)
  design-trim-gauge.md  design of the trim gauge on the Trim page, built in P3-4 (C172 G1000)
  phase4-a32nx.md       Phase 4 FlyByWire A32NX profile: main and FCU pages, Lua script XL24-A32NX.lua, import, key-by-key reference (the other A32NX pages: the docs below)
  phase4-a32nx-efis.md  Phase 4 A32NX EFIS page (main > EFIS): Captain EFIS control panel and glareshield lamps, key-by-key reference
  phase4-a32nx-overhead.md  Phase 4 A32NX overhead pages (main > OVHD > SYSTEMS): lights, ELEC, APU, fuel, ADIRS, bleed, anti-ice, key-by-key reference
  phase4-a32nx-radios.md  Phase 4 A32NX radio and transponder pages (main > EFIS > RADIO / XPDR): RMP 1, ATC/TCAS panel, key-by-key reference
  phase4-a32nx-pedestal.md  Phase 4 A32NX pedestal page (main > EFIS > PED): ECAM control panel, speed brake, gear, engines, key-by-key reference
  visionjet-g2-research.md  research for a profile of the Cirrus Vision SF50 that comes with MSFS 2024: candidate names with sources, draft layout; all Unverified (the profile built from it: visionjet-sf50.md)
  visionjet-sf50.md  VisionJet SF50 profile (MSFS 2024 default): main page and child pages, Profile Manager mapping, key-by-key reference
  cj4-research.md  research for a profile of the Cessna Citation CJ4 that comes with MSFS 2024: candidate names with sources, draft layout; all Unverified
  cj4.md  Citation CJ4 profile (MSFS 2024 default): main page and child pages, Profile Manager mapping, key-by-key reference
  b737-max8.md  Boeing 737 MAX 8 profile (MSFS 2024 default): main page and child pages, Profile Manager mapping, key-by-key reference
  longitude-research.md  research for a profile of the Cessna Citation Longitude that comes with MSFS 2024: product, public Stream Deck setups, candidate names with sources; all Unverified
  longitude.md  Citation Longitude profile (MSFS 2024 default): main page and child pages, Profile Manager mapping, key-by-key reference
  navigation.md         how pages connect (folders, back key) and the planned pages
  roadmap.md            what is built, what the plan and community profiles offer, gap list and planned units
  icons.md              optional local icon builds of the C172 G1000, A32NX, VisionJet, CJ4 and 737 MAX 8 profiles and the local icon package (Guenseli pack, personal use only, never committed)
  package.md            the package: build, install with the Profile Manager, aircraft mapping, update
  aircraft-mappings.md  every variable/event used, with verification status
  reference/            files copied out of the sim (InputEvents.txt etc.)
tests/
  manual-checklist.md
tools/
  scmon/                read-only SimConnect monitor for checking which variable a control drives
  profilegen/           generates and checks the .streamDeckProfile files from a page data file; holds the Phase 1 export they copy keys from
  package/              builds the public package (.ppp) and the local icon package
pilotsdeck/
  MSFS2024-XL/          a PilotsDeck Profile Manager "work folder"
    _Package/           package contents: same layout as the plugin folder
      package.json
      Profiles/         .streamDeckProfile files (the C172 G1000, A32NX, VisionJet, CJ4, 737 MAX 8 and Longitude profiles generated by tools/profilegen/)
      Scripts/          standard Lua scripts; global/ and image/ subfolders
      Images/
    _Releases/          built .ppp/.zip packages (not committed)
```

## Building and installing the package

In the repository folder, run `python tools/package/build_package.py`. It builds
`pilotsdeck/MSFS2024-XL/_Releases/MSFS2024-XL v<version>.ppp` (not committed) from the committed work
folder `pilotsdeck/MSFS2024-XL/_Package/`; you install it with PilotsDeck's Profile Manager. Build, install,
aircraft mapping and update steps: [docs/package.md](docs/package.md) (not yet tested with the Profile Manager).
Local icon package (personal use only, never committed; installed with the Profile Manager on 2026-11-15, look tests not yet done): `python tools/package/build_icon_package.py` packs the icon profiles, their images, the other profiles, the scripts and `Images/XL24-PadLit.png` into one `.ppp` under the git-ignored `.local/` ([docs/icons.md](docs/icons.md)).

## Ground rules (from the plan)

- Configuration first, Lua second, fork never (unless forced).
- Read actual sim state; never assume a toggle worked.
- Nothing depends on which flight controls are connected (Xbox Elite or T.16000M/TWCS).
- Record every aircraft variable/event in `docs/aircraft-mappings.md` with its verification status.

## License

[MIT](LICENSE). PilotsDeck itself is MIT-licensed by its author; this project only ships configuration,
Lua scripts and images for it.
