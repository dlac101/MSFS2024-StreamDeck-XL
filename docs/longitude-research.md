# Citation Longitude research (MSFS 2024)

## Status

Research for the profile `MSFS2024 Longitude` ([longitude.md](longitude.md), generated, not yet sim-tested).
Every name here is Unverified; the names the profile uses are in [aircraft-mappings.md](aircraft-mappings.md),
Unverified until a sim test passes.

This page collects what the public sources say about the Cessna Citation Longitude in MSFS 2024 and its Garmin
G5000 avionics: the product and how you get it, the variable and event names the sources give, the public
Stream Deck setups for it, and the cockpit control groups a Stream Deck XL profile covers. Each name cites a
source tag (listed under "Sources", with the URL and the date it was read).

**The aircraft has not been loaded on the development PC.** There is no input event list (`InputEvents.txt`)
for it, no aircraft string in the PilotsDeck log and no flyable Longitude package in the sim's package cache
(see "Is a Longitude installed"). So every input event (B-var) that a public setup uses is a lead that stays
out of this page, and the profile's first build uses SDK and Working Title names only; the input event list
and the captures follow once the aircraft is in your list ("After the first flight").

Address forms follow the PilotsDeck README, section 2.1.1 (README). Positions are row,column, 1-based, row 1
at the top.

## Product

| Product | Maker | Where sold or included | Avionics | Version and date | Source |
|---|---|---|---|---|---|
| "Cessna Citation Longitude (C700)" (user list name); "Cessna Citation Longitude" (official forum thread) | Asobo per a user list (FORUM-LIST); a Marketplace listing named Working Title (FORUM-MKT) | Premium tier per a user list (FORUM-LIST); not in Standard, can be bought in the in-sim Marketplace per users (FORUM-STD, FORUM-MKT); no official edition page found | G5000 type: the Working Title G3000 package is written to reproduce "the Garmin G3000 and G5000" (WT-G3K-OV); no source read ties that package to the Longitude by name | none public; among the aircraft updated in SU5 per a user list (FORUM-LIST, edit of 2026-04-30) | FORUM-LIST, FORUM-STD, FORUM-MKT, WT-G3K-OV |

What the sources say, and what stays open:

- **Edition: Premium, not confirmed officially.** A user list puts the Longitude in the Premium tier (15
  aircraft) and links the official forum thread and the aircraft manuals page (FORUM-LIST). Users say it is
  not in the Standard Edition and can be bought in the Marketplace (FORUM-STD, 2025-08-31). One search of
  flightsimulator.com found no official edition page. The aircraft is not in your aircraft list yet.
- **Maker: Asobo, with Working Title avionics likely.** FORUM-LIST names Asobo. A Marketplace listing named
  Working Title while the aircraft loads as an Asobo Longitude (FORUM-MKT, 2025-03-13; an MSFS Team reply
  there confirms it is usable in Free Flight). Users say Working Title makes much of the default avionics
  (FORUM-MKT).
- **2020 or 2024 aircraft: open.** The sim's package cache holds seven Longitude livery packages whose folder
  names start with `fs20-asobo-aircraft-longitude-livery-`, which points to the MSFS 2020 Asobo aircraft
  carried into 2024 (a lead from folder names only). No developer statement was found (one search summary
  claimed one; the post was not found, so it is not used).
- **Systems the sources show.** Users of the official thread report autopilot, approach arming, NAV1 frequency
  and exterior light problems in late 2024 (FORUM-LNG, 2024-11-23 to 2024-11-26); a user names the avionics
  "G3000" there. The public setups below show two batteries, two generators, an APU with its generator, L/R
  main and electrical buses with a bus tie and standby power, engine run and start buttons with covers, five
  anti-ice switches (two engines, wing, stabilizer, pitot), autothrottle, VNAV, two vertical touch controllers
  (GTC) in use, and master warning and caution buttons (DL-B, DL-A; leads).
- **Not the target.** No third-party or Marketplace Longitude aircraft other than the default was found.
  Add-on checklists and plugins for it (for example a free electronic checklist plugin, CKL-PLG) are not
  covered.

## Is a Longitude installed

No. On the development PC (looked at on 2026-12-01): the sim's streamed-package cache holds only the seven
Longitude livery packages and an AI traffic model (`fs24-asobo-passiveaircraft-citation-longitude`), each only
as packed archives with no readable `manifest.json` or `aircraft.cfg`; no flyable Longitude package (compare
`fs24-asobo-aircraft-cj4` for the CJ4); no Longitude in the Community or official package folders.
PilotsDeck's plugin folder has no `InputEvents.txt`, and its logs never name the Longitude. Users report its
files are encrypted (a forum thread on the bus tie switch, a search summary only), so even after a flight its
sim files may not be readable: the input event list and the captures are the sources then.

## Search string

**Candidate: `longitude`, pending the first flight.** PilotsDeck logs the path of the loaded aircraft's
`aircraft.cfg` (for example the 737 BBJ's `SimObjects\Airplanes\asobo_b737max\presets\...` line in the plugin
log). The flyable Longitude's path is not known until it is loaded once. The livery package names
(`fs20-asobo-aircraft-longitude-livery-*`) point to a package folder with `longitude` in its name. Like the
CJ4 in [package.md](package.md), the profile has no search string until the first flight; until then you pick
it on the Stream Deck by hand.

## Public Stream Deck setups

Judged from listing text only (nothing bought or downloaded for this page), except two free setups downloaded
for this research and read as data (DL-A, DL-B). Their files, images, layouts and texts are not used here;
their names are leads only.

| Name (as shown) | URL | Author | Plugin | Deck | Sim | Price | Terms | Updated | Covers | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|
| G5000 Deck for the Cessna Citation Longitude (Garmin G5000) 1.0.0 (DL-A) | no listing page found (CTC-SITE lists none) | Cleared to Code | its own plugin, not PilotsDeck (a setup program or a manual install) | XL, +, + XL and 15-key | 2020 and 2024 | free | none stated | 1.0.0 | autopilot modes, A/T, autopilot disconnect, heading, altitude, vertical speed and course steps and bugs, flaps, gear, parking brake, baro, Mach; the knobs, push, range, pan and cursor of two GTCs; battery, avionics, external power, pumps, anti-ice, lights, belts, speed brake, spoiler arm, auto start and shutdown, engine and fuel readouts | starting point for your own install (fits your XL; no terms stated); lead only for our key list |
| Longitude XL 1.0 (DL-B) | listing not identified | none stated in the file | PilotsDeck | Stream Deck + XL (keys and dials) | MSFS 2024 | free download | none stated | 1.0 | autopilot modes and steps, A/T, baro, master warning and caution, anti-ice (five switches), lights (ten), buses, batteries, generators, APU, external power, engine run and start, N1 and ITT gauges, flaps, speed brake, gear, fuel | lead only: made for the Stream Deck + XL, not the XL; the most Longitude input event leads (kept out of this repo) |
| MSFS 2020/2024 - Cessna Citation Longitude Stream Deck+ Profile | [89328](https://flightsim.to/addon/89328/msfs-2024-cessna-citation-longitude-stream-deck-profile) | aimoii | PilotsDeck (MobiFlight WASM, FSUIPC7 maybe) | Stream Deck + | 2020, 2024 | download, no price shown | none shown | v2.0, 2026-08-01 | baro, A/T, AP, MFD map zoom; v2.0 adds electrics, engine/APU, anti-ice/flaps/speed brake, gear/lights | lead only: Stream Deck +; users report keys broken after SU5 |
| LONGITUDE StreamDeck XL & PLUS profile and AAO Scripts | [49786](https://flightsim.to/addon/49786/longitude-streamdeck-xl-plus-profile-and-aao-scripts) | Guenseli | Axis and Ohs + its plugin | XL, + | 2020 (2024 not stated) | free download | contact before reuse, credit required | v1.2, 2023-09-10 | a full Longitude profile with long-press APU start; development stopped | lead only: needs Axis and Ohs, not stated for 2024 |
| Stream Deck 15-Button AAO Profile for Cessna Citation Longitude | [39123](https://flightsim.to/addon/39123/stream-deck-15-button-aao-profile-for-cessna-citation-longitude) | jezzzy | Axis and Ohs + its plugin | 15-key | 2020 | free (donation link) | none stated | v1.0, 2023-02-12 | electrical, deice, lights, fuel, engine start, nav/com, AP, phase pages | lead only: 15-key, MSFS 2020 |
| Cessna Citation Longitude Stream Deck + Autopilot Panel | [FP-AP](https://flightsim.to/store/product/cessna-citation-longitude-stream-deck-autopilot-panel) | Flight Panels | installer with FSUIPC7 and PilotsDeck | Stream Deck +, Mobile | 2020, 2024 | paid (price not shown) | "personal and home use" | v1.7, 2026-06-16 | AFCS keys and dials (SPD, HDG, ALT, VS), COM1/2, XPDR, baro, lighting | lead only: paid, Stream Deck + |
| AeroLens Pro Enhanced - Asobo Cessna Citation Longitude - Stream Deck Profile | [AEROLENS](https://flightsim.to/store/product/aerolens-pro-enhanced-asobo-cessna-citation-longitude-stream-deck-profile) | Flight Panels | installer with FSUIPC7 and PilotsDeck | XL, Mobile, Xeneon Edge | 2020, 2024 | paid, EUR 28.41 shown | personal and home use; EULA | v1.5, 2026-06-18 | cameras only: 5 cockpit, 8 quick view, 9 instrument, 4 showcase, 11 own views, 10 custom save and 10 load, zoom, time of day, TrackIR toggle, drone panel, colour-coded keys | lead only (paid); the feature target of our views pages |
| PilotsDeck profile for Stream Deck for Citation Longitude; PilotsDeck profile for Stream Deck+ for Citation Longitude; G3000/5000 StreamDeck+ PilotsDeck AP Profile | [88075](https://flightsim.to/addon/88075/pilotsdeck-profile-for-stream-deck-for-citation-longitude), [87914](https://flightsim.to/addon/87914/pilotsdeck-profile-for-stream-deck-for-citation-longitude), [112570](https://flightsim.to/addon/112570/g3000-5000-steamdeck-pilotsdeck-ap-profile) | not read | PilotsDeck (title) | 15-key or + (title) | not read | not read | not read | not read | the pages render only their titles for an automated reader; search summaries mention APU, gear, A/T and AP panels | lead only: not read |
| HubHop presets for the Longitude | [HH-LNG](https://hubhop.mobiflight.com/presets/?aircraft=Cessna+Citation+Longitude) | community | MobiFlight presets | - | - | free | site terms | - | not read: the site does not render for an automated reader | open: read in a browser |

Searches that found nothing: a SPAD.neXt or MobiFlight Stream Deck setup for the Longitude, an Elgato
Marketplace listing, and a Longitude profile among the PilotsDeck repository's shared integrations (PD-INT).

**Is a free one a good starter?** For your own deck, yes: DL-A (Cleared to Code's G5000 Deck) is free, made
for MSFS 2024 and the plain XL, and covers the G5000's GTC knobs and autopilot. It states no licence or terms;
its readme is written for end users to install it, so a personal install is its intended use, but no text
grants it in so many words. It runs its own plugin (not PilotsDeck), and its setup program is unsigned: the
manual route (the plugin file, then the XL profile) needs no setup program. DL-B is free and uses PilotsDeck
but is laid out for a Stream Deck + XL; it also states no terms. Neither is a base for this repo's profile:
their files never go in the public repo. Our own build adds what the repo's profiles keep: every lit key reads
the sim's own state, nothing depends on a controller or keyboard binding, the profile is generated from a data
file and checked key by key, and it installs from the package with the other profiles, with automatic
switching once the search string is known.

## Where the names come from

| Source | What it gives for the Longitude | How it was read | Sample names (location) |
|---|---|---|---|
| MSFS 2024 SDK key events and SimVars (SDK-* tags) | standard names, index 1 left and 2 right | web pages (`index.md` form) | `APU_STARTER`, `APU_GENERATOR_SWITCH_TOGGLE` (SDK-ELECE); `GEAR_TOGGLE` (SDK-GSE); `ENGINE_AUTO_START` (SDK-ENGE); `APU PCT RPM` (SDK-ELECV) |
| Working Title G3000 H events (WT-G3000H), G3000 package covers the G5000 (WT-G3K-OV) | GTC, PFD baro, range, course, softkeys; no aircraft named; pilot's GTC index not stated | web page | `AS3000_TSC_Vertical_[i]_RightKnob_Large_INC`, `..._MiddleKnob_Push`, `..._Joystick_INC`, `AS3000_PFD_[i]_BARO_INC` (WT-G3000H) |
| The aircraft's input event list | every B-var | not available until the aircraft is loaded | none yet |
| The aircraft's sim files | none | no flyable package on the PC; users report encrypted files | - |
| HubHop presets (HH-LNG) | open | the page does not render for an automated reader (recorded once) | - |
| This repo's CJ4 and VisionJet docs | standard names those profiles use, with their SDK tags | the linked docs | `K:AP_MAX_BANK_INC` ([cj4.md](cj4.md)); `K:AUTO_THROTTLE_ARM`, `(A:AUTOPILOT THROTTLE ARM, Bool)` ([visionjet-sf50.md](visionjet-sf50.md)); `lua:XL24-VIEWS:VIEW(1,0)` (same doc) |
| Public setups (DL-A, DL-B, listing pages) | leads, each "needs a source" | read as data | none here: their names stay out of this public page |
| scmon captures | which SimVar index each cockpit control drives | after the first flight | - |

Notes on the forms:

- The two downloads use different name forms for the GTC controls, and only one of them is the WT-G3000H form.
  Only the WT-G3000H form is used here. Which GTC index is the pilot's: WT-G3000H says only "instrument
  index", and the downloads differ. Working value GTC 1 and 2, fallback 2 and 3; open until the hand test.
- H-events need the MobiFlight WASM module in PilotsDeck (as the C172's G1000 keys); it is in the Community
  folder on the development PC.
- `TOGGLE_ALTERNATOR1` (the CJ4's generator key) is listed for the legacy electrical system only (SDK-ELECE).
  Whether the Longitude uses it is open; DL-B's leads point to the Longitude's own generator input events.

## Controls worth a key

"Route" says what the first build can use now (SDK or WT name) and whether the cockpit control is likely an
input event instead (on the 2024 C172, SF50 and 737 the cockpit controls drive input events, sometimes with
another index; DL-B's leads use Longitude input events for almost every switch).

| Group | Sources that name it | Route now | Likely input event? |
|---|---|---|---|
| AFCS: AP, FD, YD, HDG, NAV, APR, BC, ALT, VS, FLC, BANK | SDK-APE/SDK-APV as [cj4.md](cj4.md); DL-A, DL-B, FP-AP | standard K-events, SimVar reads | yes (leads in DL-B) |
| VNAV | DL-A, DL-B, FP-AP | none: no 2024 VNAV event (SDK-APE, as [cj4.md](cj4.md)) | yes (a lead in the downloads) |
| A/T | DL-A, DL-B, FP-AP | `K:AUTO_THROTTLE_ARM`, `(A:AUTOPILOT THROTTLE ARM, Bool)` as [visionjet-sf50.md](visionjet-sf50.md) | yes (a lead in the downloads; the SF50's A/T needed its own input events) |
| AP knobs: HDG, CRS, ALT, VS, SPD, IAS/MACH | SDK-APE as [cj4.md](cj4.md); DL-A, DL-B | K-event steps with hold to repeat | yes (leads in the downloads) |
| PFD: baro, STD, minimums, range | SDK-INSTE as [cj4.md](cj4.md); WT-G3000H (baro, range, no minimums) | `K:BAROMETRIC`, `K:KOHLSMAN_INC`; minimums later | baro may be an input event (DL-B uses L-vars and K-events) |
| GTC touch controllers | WT-G3000H (vertical GTC); DL-A, DL-B | `H:AS3000_TSC_Vertical_[i]_*`, no readable state | the H-events are the WT route |
| Lights: nav, beacon, strobe, landing, taxi, logo, recog, wing, belts, panel, cabin | SDK-ELECE, SDK-SYSV; DL-A, DL-B | standard toggles with `LIGHT` reads | yes (leads in the downloads; DL-B has two landing lights and a pulse light) |
| Electrical: batteries L/R, generators L/R, APU gen, ext power, avionics, buses, bus tie, standby | SDK-ELECE, SDK-ELECV; DL-A, DL-B | battery by index, APU gen, ext power toggle; buses and standby later | yes (leads in the downloads) |
| APU start and stop | SDK-ELECE (`APU_STARTER`, `APU_OFF_SWITCH`), SDK-ELECV (`APU PCT RPM`, `APU SWITCH`); DL-B | guarded keys | yes (a lead in the downloads) |
| Fuel pumps, crossfeed | SDK-ENGE, SDK-ENGV as [cj4-research.md](cj4-research.md); DL-A | pump toggles; crossfeed readout | likely |
| Engine start and run (two engines) | SDK-ENGE (`ENGINE_AUTO_START`, `TOGGLE_STARTER1`), SDK-ENGV; DL-A, DL-B | auto start and shutdown as guarded keys; start/run readouts | yes (leads in the downloads) |
| Anti-ice: engines, wing, stab, windshield, pitot | SDK-ENGE, SDK-AMISCE, SDK-SYSV as [cj4.md](cj4.md); DL-A, DL-B | standard toggles; stab separate later | yes (leads in the downloads) |
| Pressurization and bleed | SDK-SYSV as [cj4.md](cj4.md) | readouts only | no source for a key |
| Flaps, gear, speed brake, ground spoilers, trim | SDK-FCE, SDK-GSE, SDK-CTLV; DL-A, DL-B | standard events; gear on a long press | yes for gear and speed brake (leads in the downloads) |
| Master warning and caution | DL-B | later: `MASTER WARNING ACTIVE` named only in a search summary of the SDK release notes | yes (a lead in the downloads) |
| Radios, transponder | SDK-RADE, SDK-RADV as [cj4.md](cj4.md); FP-AP | the CJ4's pages | the GTC holds the radios; standard events as the CJ4 |
| Views, sim rate | SDK-CAMV, the shared views script ([visionjet-sf50.md](visionjet-sf50.md)); AEROLENS | the VisionJet's views and outside pages | camera indices per aircraft: a naming pass after the first flight |

## After the first flight

None of these blocks the first build.

- **L-1: the input event list and the aircraft string.** Load a Longitude flight with the Stream Deck app and
  PilotsDeck running, wait about 30 s, quit. The list goes to `docs/reference/` and settles every lead above;
  the log gives the search string.
- **L-2: captures** with the repo's read-only SimConnect monitor while you work the controls with the mouse,
  by group (electrical, lights, AFCS, engines, anti-ice, gear and spoilers), and a naming pass of the camera
  views.

## Open questions

Each has a working value the first build uses.

1. Profile name: `MSFS2024 Longitude`, fixed: it stays the same across versions.
2. GTC index: which GTC is the pilot's? Working value: GTC 1 and GTC 2 on one page; 2 and 3 as the fallback.
3. Engine start: guarded auto start and shutdown keys (long press) as the working value, or readouts only?
4. Gear: a long-press key on main (working value) or a readout only?

## Sources

| Tag | Source | Rank |
|---|---|---|
| FORUM-LIST | Official forum, user list of first-party aircraft (created 2025-10-09, edit 2026-04-30), https://forums.flightsimulator.com/t/msfs-2024-list-of-all-first-party-aircraft-with-links-to-official-info-for-each/741340, read 2026-12-01 | lead |
| FORUM-STD | Official forum, "Cessna Citation Longitude missing from standard version" (2025-08-31), https://forums.flightsimulator.com/t/cessna-citation-longitude-missing-from-standard-version/736391, read 2026-12-01 | lead |
| FORUM-MKT | Official forum, Marketplace Longitude thread (2025-03-13), https://forums.flightsimulator.com/t/marketplace-offers-working-title-cessna-longitude-with-liveries-delivers-asobo-longitude-without-liveries/710916, read 2026-12-01 | lead (one MSFS Team reply) |
| FORUM-LNG | Official forum, MSFS2024 Cessna Citation Longitude thread, page 1, https://forums.flightsimulator.com/t/msfs2024-cessna-citation-longitude/664575, read 2026-12-01 | lead |
| WT-G3K-OV | MSFS Avionics Framework docs (2024), G3000 overview, https://microsoft.github.io/msfs-avionics-mirror/2024/docs/avionics/g3000/overview, read 2026-12-01 | developer |
| WT-G3000H | MSFS Avionics Framework docs (2024), G3000 H event list, https://microsoft.github.io/msfs-avionics-mirror/2024/docs/avionics/g3000/h-event-list, read 2026-12-01 | developer |
| SDK-ELECE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-electrical-events/, read 2026-12-01 | official |
| SDK-ENGE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-engine-events/, read 2026-12-01 | official |
| SDK-FCE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-flight-control-events/, read 2026-12-01 | official |
| SDK-GSE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-general-systems-events/, read 2026-12-01 | official |
| SDK-SYSV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-system-variables/, read 2026-12-01 | official |
| SDK-ENGV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-engine-variables/, read 2026-12-01 | official |
| SDK-ELECV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-electrics-variables/, read 2026-12-01 | official |
| SDK-APE, SDK-APV, SDK-RADE, SDK-RADV, SDK-INSTE, SDK-AMISCE, SDK-CTLV, SDK-CAMV | as in [cj4.md](cj4.md) and [visionjet-sf50.md](visionjet-sf50.md) | official |
| README | PilotsDeck README, https://github.com/Fragtality/PilotsDeck/blob/master/README.md (2.1.1 address syntax; B-vars and InputEvents.txt), read 2026-12-01 | plugin developer |
| PD-INT | PilotsDeck repository, Integrations folder, https://github.com/Fragtality/PilotsDeck/tree/master/Integrations, read 2026-12-01 | plugin developer |
| HH-LNG | HubHop presets, https://hubhop.mobiflight.com/presets/?aircraft=Cessna+Citation+Longitude, tried 2026-12-01 (does not render for an automated reader) | lead |
| AEROLENS | flightsim.to store, AeroLens Pro Enhanced Longitude profile (Flight Panels), https://flightsim.to/store/product/aerolens-pro-enhanced-asobo-cessna-citation-longitude-stream-deck-profile, read 2026-12-01 | lead |
| FP-AP | flightsim.to store, Longitude Stream Deck + Autopilot Panel (Flight Panels), https://flightsim.to/store/product/cessna-citation-longitude-stream-deck-autopilot-panel, read 2026-12-01 | lead |
| 89328, 49786, 39123 | flightsim.to listings in the table above, read 2026-12-01 | lead |
| 88075, 87914, 112570 | flightsim.to listings in the table above, titles only (2026-12-01) | lead |
| CTC-SITE | Cleared to Code's site, https://clearedtocode.com, read 2026-12-01 (no Longitude product listed) | lead |
| CKL-PLG | flightsim.to, Garmin G3000/5000 electronic checklist plugin, https://flightsim.to/addon/76391/garmin-g3000-5000-electronic-checklist-plugin, read 2026-12-01 | lead |
| DL-A | Cleared to Code, "G5000 Deck for the Cessna Citation Longitude (Garmin G5000)" 1.0.0, a free download, read as data 2026-12-01 | lead |
| DL-B | "Longitude XL 1.0", a free PilotsDeck profile download, read as data 2026-12-01 | lead |
