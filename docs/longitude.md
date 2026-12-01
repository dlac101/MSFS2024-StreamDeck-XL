# Citation Longitude profile (MSFS 2024 default Cessna Citation Longitude)

**Status: generated (LONG-1), not yet sim-tested; 17 pages, 275 keys.** The profile `MSFS2024 Longitude` is
built by the generator, but nothing on it has been tried in the app or the sim yet: the Longitude is not yet
in the aircraft list of the development PC. Every name below is recorded as "Unverified" in
[aircraft-mappings.md](aircraft-mappings.md) ("Cessna Citation Longitude (MSFS 2024 default, LONG-1)") until
the checks in [tests/manual-checklist.md](../tests/manual-checklist.md), section "Citation Longitude profile
(LONG-1)", pass.

Goal: a first useful profile for the Cessna Citation Longitude that comes with MSFS 2024 (the default
aircraft, no add-on or mod), with its Garmin G5000 type avionics. It is built on the CJ4 profile
([cj4.md](cj4.md)): the same main grid, the same folder positions and fourteen of its pages, with the changes
the tables below name; the views and outside pages are the VisionJet's camera view pages
([visionjet-sf50.md](visionjet-sf50.md), "Views and outside views (VIEWS-1)"), and the GTC page is new. 17
pages, 275 keys (the 16 back keys not counted). Every readout and lit key shows the sim's own value, except
the two pads' ENTRY readouts and the COM pad's digit and CLR lights, which show what the script holds or took
(as on the CJ4). No key assumes its press worked.

**Built without the Longitude's input event list.** PilotsDeck writes that list (`InputEvents.txt`) when a
flight in the aircraft loads, and no Longitude flight has been loaded yet. So the profile uses only names with
a source: the standard events and SimVars of the MSFS 2024 SDK and the Working Title G3000 H-events (the
Working Title G3000 package is written for the G3000 and the G5000, WT-G3K-OV). A control with no such name is
empty or left for later ("Not on these pages, and why"). Where the cockpit switch is likely an input event, as
on the 2024 C172, VisionJet and 737, the key uses the standard event until the list is known ("Which route
each key uses").

Research, the public setups and the candidate names: [longitude-research.md](longitude-research.md). The data
file is `tools/profilegen/longitude.json`; the key tables below are the reference, and
`python tools/profilegen/check.py tools/profilegen/longitude.json` compares the profile with them key by key.
The sim rate, COM pad and transponder pages call the C172's scripts `XL24-SIMRATE.lua`, `XL24-COMPAD.lua` and
`XL24-XPDRPAD.lua`, the views and outside pages the VisionJet's `XL24-VIEWS.lua`; this profile's own script
`XL24-LONG.lua` (in the package's `Scripts` folder) runs hold to repeat ("Hold to repeat"). The COM pad also
needs the package's image `Images/XL24-PadLit.png`.

Nothing in this profile uses keyboard bindings, vJoy or anything tied to a controller: the keys send standard
SimConnect events, H-events and Lua functions, write two SimVars (the camera state and the transponder
state, the views script writes the camera SimVars too), and read SimVars and PilotsDeck's internal and Lua
values, so they work the same with the Xbox Elite controller and the T.16000M + TWCS. The GTC keys are
H-events, so this profile needs the MobiFlight WASM module in the Community folder, as the C172's G1000 keys
do.

## The aircraft and how to pick the profile

- **Target:** the Cessna Citation Longitude that comes with MSFS 2024 (a user list puts it in the Premium
  tier; users say it can be bought in the in-sim Marketplace; [longitude-research.md](longitude-research.md),
  "Product"). If another variant or an add-on Longitude is used later, it gets its own sources and these rows
  stay.
- **Not installed yet:** no flyable Longitude package on the development PC, no `InputEvents.txt` for it and
  no PilotsDeck log line that names it ([longitude-research.md](longitude-research.md), "Is a Longitude
  installed").
- **Picking the profile:** there is no Profile Manager search string yet ("Profile Manager mapping"), so pick
  `MSFS2024 Longitude` on the Stream Deck by hand until the first flight gives the aircraft string.

## Where the pages sit

The main page has no back key. Every child page has its back key at 1,1; at most two folder levels
([navigation.md](navigation.md), "MSFS2024 Longitude pages"). The first-level pages open from main and their
back keys return to main; outside returns to views, and the ten pages under MORE return to more.

| Opened by | Page | Level | Holds |
|---|---|---|---|
| main 1,7 `TRIM` | trim | 1 | the CJ4's trim page (elevator, aileron and rudder trim keys and gauges; the six trim keys hold to repeat) plus SPD BRK and SPLR ARM |
| main 1,8 `VIEWS` | views | 1 | the VisionJet's views page: the camera row, MAP, the OUTSIDE folder, five pilot and nine instrument view keys with generic titles |
| views 1,8 `OUTSIDE` | outside | 2 | the VisionJet's outside page as it is: CHASE, the camera readouts, 8 external quick views and 16 environment cameras |
| main 3,7 `SIM RATE` | simrate | 1 | the CJ4's sim rate page as it is (`XL24-SIMRATE.lua`) |
| main 3,8 `CHECKLIST` | checklist | 1 | the back key only; 1,2 is kept empty for a checklist key |
| main 4,8 `MORE` | more | 1 | ten folder keys |
| more 1,2 `GTC` | gtc | 2 | new: the knobs and joystick of two vertical GTCs by H-event, no lights |
| more 1,4 `V-SPEEDS` | vspeeds | 2 | the CJ4's V-speeds page as it is |
| more 1,5 `COM PAD` | compad | 2 | the CJ4's COM pad page as it is (`XL24-COMPAD.lua`) |
| more 1,6 `AUTOPILOT` | autopilot | 2 | the CJ4's autopilot page plus A/T |
| more 1,7 `XPDR` | xpdr | 2 | the CJ4's transponder page as it is (`XL24-XPDRPAD.lua`) |
| more 1,8 `RADIOS` | radios | 2 | the CJ4's radios page as it is (hold to repeat by `XL24-LONG.lua`) |
| more 2,2 `SYSTEMS` | systems | 2 | batteries L and R, generators, avionics, APU generator, external power, the APU start and off keys (long press only), electrical, hydraulic and APU readouts, fuel transfer and pump keys |
| more 2,3 `ENGINE` | engine | 2 | the CJ4's engine readouts plus AUTO START and AUTO STOP (long press only) |
| more 2,4 `ICE/ENV` | iceenv | 2 | the CJ4's ice protection keys and pressurization readouts |
| more 2,5 `LIGHTS` | lights | 2 | the CJ4's lights page plus LOGO |

MORE 1,3 and 2,6 to 2,8 show nothing and do nothing: they are kept for later pages ("Not on these pages, and
why").

## Layouts

Positions are **row,column**, 1-based, row 1 at the top. `>` marks a folder key, `-` an empty position.
**Bold** keys hold to repeat ("Hold to repeat"); (L) marks a key that acts on a long press only ("Guarded
keys").

**main**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | BAT | N1 | - | PARK | GEAR (L) | FLAPS | TRIM > | VIEWS > |
| **Row 2** | AP | HDG | ALT | VS | NAV | APR | FLC | FD |
| **Row 3** | COM1 | XPDR | ATC | MAP | CDI | BARO | SIM RATE > | CHECKLIST > |
| **Row 4** | NAV LT | BCN | STRB | LDG | TAXI | PITOT | ICE | MORE > |

**trim**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | - | - | - | - | SPD BRK | SPLR ARM | - |
| **Row 2** | - | **TRIM UP** | - | - | - | **AIL L** | AIL TRIM | **AIL R** |
| **Row 3** | - | - | - | TRIM | - | **RUD L** | RUD TRIM | **RUD R** |
| **Row 4** | - | **TRIM DN** | - | - | - | - | - | - |

**views**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | COCKPIT | EXTERNAL | CAMERA | VIEW | VIEW NO | MAP | OUTSIDE > |
| **Row 2** | PILOT 1 | PILOT 2 | PILOT 3 | PILOT 4 | PILOT 5 | - | - | - |
| **Row 3** | INSTR 1 | INSTR 2 | INSTR 3 | INSTR 4 | INSTR 5 | INSTR 6 | INSTR 7 | INSTR 8 |
| **Row 4** | INSTR 9 | - | - | - | - | - | - | - |

**outside**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | - | CHASE | CAMERA | VIEW | VIEW NO | - | - |
| **Row 2** | LEFT | NOSE | RIGHT | TOP | R FRONT | L FRONT | R REAR | L REAR |
| **Row 3** | TAIL CAM | WING | GEAR | NOSE | NOSE CL | L FRONT 3/4 | NOSE LOW | TAIL |
| **Row 4** | OVERHEAD | R REAR 3/4 | COCKPIT EXT | AFT VIEW | R SEAT | C SEAT | DOOR | L SEAT |

**checklist**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | - | - | - | - | - | - | - |
| **Row 2** | - | - | - | - | - | - | - | - |
| **Row 3** | - | - | - | - | - | - | - | - |
| **Row 4** | - | - | - | - | - | - | - | - |

**more**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | GTC > | - | V-SPEEDS > | COM PAD > | AUTOPILOT > | XPDR > | RADIOS > |
| **Row 2** | - | SYSTEMS > | ENGINE > | ICE/ENV > | LIGHTS > | - | - | - |
| **Row 3** | - | - | - | - | - | - | - | - |
| **Row 4** | - | - | - | - | - | - | - | - |

**gtc**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | GTC1 OUT- | GTC1 OUT+ | GTC1 PUSH | - | GTC2 OUT- | GTC2 OUT+ | GTC2 PUSH |
| **Row 2** | - | GTC1 IN- | GTC1 IN+ | GTC1 LONG | - | GTC2 IN- | GTC2 IN+ | GTC2 LONG |
| **Row 3** | - | GTC1 MID- | GTC1 MID+ | GTC1 MID PUSH | - | GTC2 MID- | GTC2 MID+ | GTC2 MID PUSH |
| **Row 4** | - | GTC1 RNG- | GTC1 RNG+ | GTC1 JOY PUSH | - | GTC2 RNG- | GTC2 RNG+ | GTC2 JOY PUSH |

**vspeeds**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | VS0 | VS1 | VR | - | CLIMB | - | - |
| **Row 2** | - | CRUISE | - | VNE | VFE | - | - | - |
| **Row 3** | - | - | - | - | - | - | - | - |
| **Row 4** | - | - | - | - | - | - | - | - |

**simrate**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | 1X | SLOWER | RATE | FASTER | - | - | - |
| **Row 2** | - | - | - | - | - | - | - | - |
| **Row 3** | - | - | - | - | - | - | - | - |
| **Row 4** | - | - | - | - | - | - | - | - |

**compad**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | COM1 | ENTRY | - | - | 7 | 8 | 9 |
| **Row 2** | - | STBY ID | - | - | - | 4 | 5 | 6 |
| **Row 3** | - | - | - | - | - | 1 | 2 | 3 |
| **Row 4** | - | - | - | - | - | CLR | 0 | ENT |

**autopilot**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | AP | FD | HDG | NAV | APR | BC | - |
| **Row 2** | ALT | **HDG+** | **CRS+** | **ALT+** | **VS+** | **SPD+** | YD | BANK |
| **Row 3** | VS | HDG BUG | CRS1 | ALT SEL | VS TGT | SPD TGT | MACH TGT | IAS/MACH |
| **Row 4** | FLC | **HDG-** | **CRS-** | **ALT-** | **VS-** | **SPD-** | A/T | - |

**xpdr**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | XPDR | ENTRY | MODE | - | 7 | - | - |
| **Row 2** | - | STBY | ON | ALT | - | 4 | 5 | 6 |
| **Row 3** | - | IDENT | VFR | - | - | 1 | 2 | 3 |
| **Row 4** | - | - | - | - | - | CLR | 0 | ENT |

**radios**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | NAV1 | NAV1 ID | NAV2 | NAV2 ID | COM2 | COM2 ID | BARO |
| **Row 2** | - | **MHZ+** | **KHZ+** | **MHZ+** | **KHZ+** | **MHZ+** | **KHZ+** | **BARO+** |
| **Row 3** | - | **MHZ-** | **KHZ-** | **MHZ-** | **KHZ-** | **MHZ-** | **KHZ-** | **BARO-** |
| **Row 4** | - | - | - | - | - | MIC1 | MIC2 | - |

**systems**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | BAT L | BAT R | GEN L | GEN R | AVIONICS | APU GEN | EXT PWR |
| **Row 2** | - | BUS V | BATT A | HYD PSI | APU % | APU START (L) | APU OFF (L) | - |
| **Row 3** | - | XFER | PUMP L | PUMP R | - | - | - | - |
| **Row 4** | - | - | - | - | - | - | - | - |

**engine**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | N1 L | N2 L | ITT L | FF L | OIL P L | OIL T L | - |
| **Row 2** | - | N1 R | N2 R | ITT R | FF R | OIL P R | OIL T R | - |
| **Row 3** | - | START L | RUN L | IGN L | - | FUEL L | FUEL R | FUEL TOT |
| **Row 4** | - | START R | RUN R | IGN R | - | AUTO START (L) | AUTO STOP (L) | - |

**iceenv**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | ENG AI L | ENG AI R | WING/STAB | WSHLD | - | - | - |
| **Row 2** | - | - | - | - | - | - | - | - |
| **Row 3** | - | - | CAB ALT | CAB RATE | DIFF | DUMP | - | - |
| **Row 4** | - | - | - | - | - | - | - | - |

**lights**

| | Col 1 | Col 2 | Col 3 | Col 4 | Col 5 | Col 6 | Col 7 | Col 8 |
|---|---|---|---|---|---|---|---|---|
| **Row 1** | < back | RECOG | WING | LOGO | - | - | - | - |
| **Row 2** | - | BELTS | NO SMOKE | - | - | - | - | - |
| **Row 3** | - | CABIN | PANEL | - | - | - | - | - |
| **Row 4** | - | - | - | - | - | - | - | - |

The simrate, vspeeds, compad and xpdr pages have the CJ4's layouts ([cj4.md](cj4.md), "Layouts"), the views
and outside pages the VisionJet's ([visionjet-sf50.md](visionjet-sf50.md), "Key table: views" and "Key table:
outside") with other titles in rows 2 to 4 of views.

## Key table

Columns as in [cj4.md](cj4.md), "Key table"; the template codes (T2 to GL) are under "What each key holds".
Tags in brackets are under "Sources". The main page is the CJ4's main page key for key; only GEAR changed: it
now lowers and raises the gear on a long press ("Guarded keys"). The CJ4's checklist
tags (its own checklist file) are left out: they are no source for the Longitude. The main page has no
hold-to-repeat key.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | `BAT` | Dynamic Button | T2 | `K:TOGGLE_MASTER_BATTERY:1` [SDK-ELECE] | `(A:ELECTRICAL MASTER BATTERY:1, Bool)` [SDK-ELECV] | On/Off image |
| 1,2 | `N1` | Display Value | T3 | none | `(A:TURB ENG N1:1, Percent)` [SDK-ENGV] | Format `1.1` |
| 1,3 |  | Empty |  |  |  | Fuel pump: the Longitude's pump keys are on SYSTEMS 3,3 and 3,4 ("Key table: systems") |
| 1,4 | `PARK` | Dynamic Button | T2 | `K:PARKING_BRAKES` [AM; failed in the SF50] | `(A:BRAKE PARKING POSITION, Bool)` [AM, SDK-GEARV] | On/Off image |
| 1,5 | `GEAR` | Display Value | GL | none on a short press; Second (long press) `K:GEAR_TOGGLE` [SDK-GSE; README 2.1] | `(A:GEAR HANDLE POSITION, Bool)` [SDK-GEARV] | Mappings `0=UP:1=DOWN` |
| 1,6 | `FLAPS` | Display Value | T3 | Main `K:FLAPS_INCR`, Second (long press) `K:FLAPS_DECR` [SDK-FCE, README 2.1] | `(A:FLAPS HANDLE INDEX, number)` [SDK-CTLV] | Format `1.0` |
| 1,7 | `TRIM` | Folder | (Stream Deck) | Opens the child page **trim** | none | Folder; the page's keys: "Key table: trim" below |
| 1,8 | `VIEWS` | Folder | (Stream Deck) | Opens the child page **views** | none | Folder; the page's keys: "Key table: views" below |
| 2,1 | `AP` | Dynamic Button | T2 (template) | `K:AP_MASTER` [AM] | `(A:AUTOPILOT MASTER, Bool)` [AM] | On/Off image |
| 2,2 | `HDG` | Dynamic Button | T2 | `K:AP_HDG_HOLD` [SDK-APE] | `(A:AUTOPILOT HEADING LOCK, Bool)` [SDK-APV] | On/Off image |
| 2,3 | `ALT` | Dynamic Button | T2 | `K:AP_ALT_HOLD` [SDK-APE] | `(A:AUTOPILOT ALTITUDE LOCK, Bool)` [SDK-APV] | On/Off image |
| 2,4 | `VS` | Dynamic Button | T2 | `K:AP_VS_HOLD` [SDK-APE] | `(A:AUTOPILOT VERTICAL HOLD, Bool)` [SDK-APV] | On/Off image |
| 2,5 | `NAV` | Dynamic Button | T2 | `K:AP_NAV1_HOLD` [SDK-APE] | `(A:AUTOPILOT NAV1 LOCK, Bool)` [SDK-APV] | On/Off image |
| 2,6 | `APR` | Dynamic Button | T2 | `K:AP_APR_HOLD` [SDK-APE] | `(A:AUTOPILOT APPROACH HOLD, Bool)` [SDK-APV] | On/Off image |
| 2,7 | `FLC` | Dynamic Button | T2 | `K:FLIGHT_LEVEL_CHANGE` [SDK-APE] | `(A:AUTOPILOT FLIGHT LEVEL CHANGE, Bool)` [SDK-APV] | On/Off image |
| 2,8 | `FD` | Dynamic Button | T2 | `K:TOGGLE_FLIGHT_DIRECTOR` [SDK-APE] | `(A:AUTOPILOT FLIGHT DIRECTOR ACTIVE, Bool)` [SDK-APV] | On/Off image |
| 3,1 | `COM1` | COM Radio | T4 | `K:COM_STBY_RADIO_SWAP` [SDK-RADE] | Active `(A:COM ACTIVE FREQUENCY:1, MHz)`, Standby `(A:COM STANDBY FREQUENCY:1, MHz)` [SDK-RADV, SDK-UNITS] | Format `3` |
| 3,2 | `XPDR` | Display Value | T3 | none | `(A:TRANSPONDER CODE:1, Bco16)` [SDK-RADV] | Decode BCD, Format `4.0` |
| 3,3 | `ATC` | Simple Button | T5 | `K:SIMUI_WINDOW_HIDESHOW` [SDK-MISCE] | none (a sim window has no state) | fixed image |
| 3,4 | `MAP` | Simple Button | T5 | `K:FLIGHT_MAP` [SDK-MISCE] | none (a sim window has no state) | fixed image |
| 3,5 | `CDI` | Display Value | T3 | `K:TOGGLE_GPS_DRIVES_NAV1` [SDK-RADE] | `(A:GPS DRIVES NAV1, Bool)` [SDK-RADV] | Mappings `0=VLOC:1=GPS` |
| 3,6 | `BARO` | Display Value | T3 | Main `K:BAROMETRIC` [SDK-INSTE], Second (long press) `K:BAROMETRIC_STD_PRESSURE` [SDK-INSTE; HH-MS; README 2.1; as visionjet-sf50.md] | `(A:KOHLSMAN SETTING HG:1, inHg)` [SDK-SYSV] | Format `2.2` |
| 3,7 | `SIM RATE` | Folder | (Stream Deck) | Opens the child page **simrate** | none | Folder; the page's keys: "Key table: simrate" below |
| 3,8 | `CHECKLIST` | Folder | (Stream Deck) | Opens the child page **checklist** | none | Folder; the page's keys: "Key table: checklist" below |
| 4,1 | `NAV LT` | Dynamic Button | T2 | `K:TOGGLE_NAV_LIGHTS` [SDK-ELECE] | `(A:LIGHT NAV, Bool)` [SDK-SYSV] | On/Off image |
| 4,2 | `BCN` | Dynamic Button | T2 | `K:TOGGLE_BEACON_LIGHTS` [SDK-ELECE] | `(A:LIGHT BEACON, Bool)` [SDK-SYSV] | On/Off image |
| 4,3 | `STRB` | Dynamic Button | T2 | `K:STROBES_TOGGLE` [SDK-ELECE] | `(A:LIGHT STROBE, Bool)` [SDK-SYSV] | On/Off image |
| 4,4 | `LDG` | Dynamic Button | T2 | `K:LANDING_LIGHTS_TOGGLE` [SDK-ELECE] | `(A:LIGHT LANDING, Bool)` [SDK-SYSV] | On/Off image |
| 4,5 | `TAXI` | Dynamic Button | T2 | `K:TOGGLE_TAXI_LIGHTS` [SDK-ELECE] | `(A:LIGHT TAXI, Bool)` [SDK-SYSV] | On/Off image |
| 4,6 | `PITOT` | Dynamic Button | T2 | `K:PITOT_HEAT_TOGGLE` [SDK-AMISCE] | `(A:PITOT HEAT, Bool)` [SDK-SYSV] | On/Off image |
| 4,7 | `ICE` | Dynamic Button | T2 | `K:TOGGLE_STRUCTURAL_DEICE` [SDK-AMISCE] | `(A:STRUCTURAL DEICE SWITCH, Bool)` [SDK-SYSV] | On/Off image |
| 4,8 | `MORE` | Folder | (Stream Deck) | Opens the child page **more** | none | Folder; the page's keys: "Key table: more" below |

## Key table: trim

The CJ4's trim page ([cj4.md](cj4.md), "Key table: trim") plus two keys in row 1: SPD BRK toggles the speed
brake and shows the handle position in percent, SPLR ARM arms the ground spoilers, lit from the armed
SimVar. The six trim keys hold to repeat (H1), at most 8 s per hold, by this profile's `XL24-LONG.lua`.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the main page | none | Back key |
| 1,2 | | Empty | | | | |
| 1,3 | | Empty | | | | |
| 1,4 | | Empty | | | | |
| 1,5 | | Empty | | | | |
| 1,6 | `SPD BRK` | Display Value | T3 | `K:SPOILERS_TOGGLE` [SDK-FCE] | `(A:SPOILERS HANDLE POSITION, percent)` [SDK-CTLV, SDK-UNITS] | Format `1.0` |
| 1,7 | `SPLR ARM` | Dynamic Button | T2 | `K:SPOILERS_ARM_TOGGLE` [SDK-FCE] | `(A:SPOILERS ARMED, Bool)` [SDK-CTLV] | On/Off image |
| 1,8 | | Empty | | | | |
| 2,1 | | Empty | | | | |
| 2,2 | `TRIM UP` | Simple Button | H1 | `lua:XL24-LONG:HOLD(25)` key down, `lua:XL24-LONG:RELEASE(25)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:ELEV_TRIM_UP` [SDK-FCE] | none (the gauge 3,4 shows the result) | fixed image |
| 2,3 | | Empty | | | | |
| 2,4 | | Empty | | | | |
| 2,5 | | Empty | | | | |
| 2,6 | `AIL L` | Simple Button | H1 | `lua:XL24-LONG:HOLD(27)` key down, `lua:XL24-LONG:RELEASE(27)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AILERON_TRIM_LEFT` [SDK-FCE] | none (the gauge 2,7 shows the result) | fixed image |
| 2,7 | `AIL TRIM` | Display Gauge | T9 | none | `(A:AILERON TRIM PCT, percent)` [SDK-CTLV, SDK-UNITS] | Format `1.1`; horizontal bar, values right (Orientation Right, saved `0`), `-100` to `100`, center line, pointer |
| 2,8 | `AIL R` | Simple Button | H1 | `lua:XL24-LONG:HOLD(28)` key down, `lua:XL24-LONG:RELEASE(28)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AILERON_TRIM_RIGHT` [SDK-FCE] | none (the gauge 2,7 shows the result) | fixed image |
| 3,1 | | Empty | | | | |
| 3,2 | | Empty | | | | |
| 3,3 | | Empty | | | | |
| 3,4 | `TRIM` | Display Gauge | T9 | none | `(A:ELEVATOR TRIM PCT EX2, percent)` [SDK-CTLV, SDK-UNITS] | Format `1.0`; vertical bar, values up (Orientation Up, saved `-90`), `-100` to `100`, center line, pointer |
| 3,5 | | Empty | | | | |
| 3,6 | `RUD L` | Simple Button | H1 | `lua:XL24-LONG:HOLD(29)` key down, `lua:XL24-LONG:RELEASE(29)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:RUDDER_TRIM_LEFT` [SDK-FCE] | none (the gauge 3,7 shows the result) | fixed image |
| 3,7 | `RUD TRIM` | Display Gauge | T9 | none | `(A:RUDDER TRIM PCT, percent)` [SDK-CTLV, SDK20-CTLV, SDK-UNITS] | Format `1.1`; horizontal bar, values right (Orientation Right, saved `0`), `-100` to `100`, center line, pointer |
| 3,8 | `RUD R` | Simple Button | H1 | `lua:XL24-LONG:HOLD(30)` key down, `lua:XL24-LONG:RELEASE(30)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:RUDDER_TRIM_RIGHT` [SDK-FCE] | none (the gauge 3,7 shows the result) | fixed image |
| 4,1 | | Empty | | | | |
| 4,2 | `TRIM DN` | Simple Button | H1 | `lua:XL24-LONG:HOLD(26)` key down, `lua:XL24-LONG:RELEASE(26)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:ELEV_TRIM_DN` [SDK-FCE] | none (the gauge 3,4 shows the result) | fixed image |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | | Empty | | | | |
| 4,7 | | Empty | | | | |
| 4,8 | | Empty | | | | |

## Key table: views

The VisionJet's views page ([visionjet-sf50.md](visionjet-sf50.md), "Key table: views"): row 1 as it is, and
the view keys of rows 2 to 4 with the Longitude's working values (the indexes 0 to 4 of the pilot views and 0
to 8 of the instrument views) and generic titles until a naming pass in the Longitude ("Views and outside
views").

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 |  | Back | (Stream Deck) | Returns to the main page | none | Back key |
| 1,2 | `COCKPIT` | Dynamic Button | T6 | `(A:CAMERA STATE, Enum)`, On `$=2` / Off `` [SDK-CAMV, README 2.1.1, 2.1.2] | `(A:CAMERA STATE, Enum)` [SDK-CAMV, SDK-UNITS] | On/Off image: On `2`, Off `3` |
| 1,3 | `EXTERNAL` | Dynamic Button | T6 | `(A:CAMERA STATE, Enum)`, On `$2,=3<` / Off `` [SDK-CAMV, README 2.1.1, 2.1.2] | `(A:CAMERA STATE, Enum)` [SDK-CAMV, SDK-UNITS] | On/Off image: On `3`, Off `2` |
| 1,4 | `CAMERA` | Display Value | T3 | none | `(A:CAMERA STATE, Enum)` [SDK-CAMV, SDK-UNITS] | Mappings `2=COCKPIT:3=CHASE:4=FIXED:5=ENV:7=SHOWCASE:8=DRONE` |
| 1,5 | `VIEW` | Display Value | T3 | none | `(A:CAMERA VIEW TYPE AND INDEX:0, Enum)` [SDK-CAMV, SDK-UNITS] | Mappings `0=OTHER:1=PILOT:2=INSTR:3=QUICK:4=QV EXT:5=VIEW` |
| 1,6 | `VIEW NO` | Display Value | T3 | none | `(A:CAMERA VIEW TYPE AND INDEX:1, number)` [SDK-CAMV, SDK-UNITS] | Format `1.0` |
| 1,7 | `MAP` | Simple Button | T5 | `K:FLIGHT_MAP` [SDK-MISCE] | none (a sim window has no state) | fixed image |
| 1,8 | `OUTSIDE` | Folder | (Stream Deck) | Opens the child page **outside** | none | Folder; the page's keys: "Key table: outside" below |
| 2,1 | `PILOT 1` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(1,0)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,1,0)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,2 | `PILOT 2` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(1,1)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,1,1)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,3 | `PILOT 3` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(1,2)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,1,2)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,4 | `PILOT 4` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(1,3)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,1,3)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,5 | `PILOT 5` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(1,4)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,1,4)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,6 |  | Empty |  |  |  |  |
| 2,7 |  | Empty |  |  |  |  |
| 2,8 |  | Empty |  |  |  |  |
| 3,1 | `INSTR 1` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,0)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,0)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,2 | `INSTR 2` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,1)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,1)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,3 | `INSTR 3` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,2)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,2)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,4 | `INSTR 4` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,3)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,3)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,5 | `INSTR 5` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,4)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,4)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,6 | `INSTR 6` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,5)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,5)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,7 | `INSTR 7` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,6)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,6)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,8 | `INSTR 8` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,7)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,7)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,1 | `INSTR 9` | Dynamic Button | T6L | `lua:XL24-VIEWS:VIEW(2,8)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(2,2,8)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,2 |  | Empty |  |  |  |  |
| 4,3 |  | Empty |  |  |  |  |
| 4,4 |  | Empty |  |  |  |  |
| 4,5 |  | Empty |  |  |  |  |
| 4,6 |  | Empty |  |  |  |  |
| 4,7 |  | Empty |  |  |  |  |
| 4,8 |  | Empty |  |  |  |  |

## Key table: outside

The VisionJet's outside page ([visionjet-sf50.md](visionjet-sf50.md), "Key table: outside") as it is: the
external quick views and environment cameras that the VisionJet's naming pass found. Which of them the
Longitude has is a test item ("Views and outside views").

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 |  | Back | (Stream Deck) | Returns to the views page | none | Back key |
| 1,2 |  | Empty |  |  |  |  |
| 1,3 | `CHASE` | Dynamic Button | T6L | `lua:XL24-VIEWS:CHASE(3)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,0,0)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 1,4 | `CAMERA` | Display Value | T3 | none | `(A:CAMERA STATE, Enum)` [SDK-CAMV, SDK-UNITS] | Mappings `2=COCKPIT:3=CHASE:4=FIXED:5=ENV:7=SHOWCASE:8=DRONE` |
| 1,5 | `VIEW` | Display Value | T3 | none | `(A:CAMERA VIEW TYPE AND INDEX:0, Enum)` [SDK-CAMV, SDK-UNITS] | Mappings `0=OTHER:1=PILOT:2=INSTR:3=QUICK:4=QV EXT:5=VIEW` |
| 1,6 | `VIEW NO` | Display Value | T3 | none | `(A:CAMERA VIEW TYPE AND INDEX:1, number)` [SDK-CAMV, SDK-UNITS] | Format `1.0` |
| 1,7 |  | Empty |  |  |  |  |
| 1,8 |  | Empty |  |  |  |  |
| 2,1 | `LEFT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,0)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,0)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,2 | `NOSE` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,1)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,1)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,3 | `RIGHT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,2)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,2)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,4 | `TOP` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,3)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,3)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,5 | `R FRONT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,4)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,4)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,6 | `L FRONT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,5)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,5)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,7 | `R REAR` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,6)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,6)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 2,8 | `L REAR` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(3,4,7)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(3,4,7)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,1 | `TAIL CAM` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,0)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,0)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,2 | `WING` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,1)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,1)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,3 | `GEAR` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,2)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,2)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,4 | `NOSE` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,3)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,3)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,5 | `NOSE CL` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,4)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,4)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,6 | `L FRONT 3/4` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,5)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,5)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,7 | `NOSE LOW` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,7)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,7)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 3,8 | `TAIL` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,8)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,8)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,1 | `OVERHEAD` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,9)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,9)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,2 | `R REAR 3/4` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,10)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,10)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,3 | `COCKPIT EXT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,16)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,16)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,4 | `AFT VIEW` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,11)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,11)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,5 | `R SEAT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,12)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,12)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,6 | `C SEAT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,13)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,13)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,7 | `DOOR` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,14)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,14)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |
| 4,8 | `L SEAT` | Dynamic Button | T6L | `lua:XL24-VIEWS:OUT(5,5,15)` [README-LUA 2.1.1 LUAFUNC; SDK-CAMV] | `lua:XL24-VIEWS:IS(5,5,15)` [README-LUA 2.1.1, 3.5] | On/Off image: On `1`, Off `0` |

## Key table: checklist

The back key only. 1,2 is kept for a checklist key ("Not on these pages, and why").

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the main page | none | Back key |
| 1,2 | | Empty | | | | CKLST: kept for a checklist key; no sourced name for the Longitude yet |
| 1,3 | | Empty | | | | |
| 1,4 | | Empty | | | | |
| 1,5 | | Empty | | | | |
| 1,6 | | Empty | | | | |
| 1,7 | | Empty | | | | |
| 1,8 | | Empty | | | | |
| 2,1 | | Empty | | | | |
| 2,2 | | Empty | | | | |
| 2,3 | | Empty | | | | |
| 2,4 | | Empty | | | | |
| 2,5 | | Empty | | | | |
| 2,6 | | Empty | | | | |
| 2,7 | | Empty | | | | |
| 2,8 | | Empty | | | | |
| 3,1 | | Empty | | | | |
| 3,2 | | Empty | | | | |
| 3,3 | | Empty | | | | |
| 3,4 | | Empty | | | | |
| 3,5 | | Empty | | | | |
| 3,6 | | Empty | | | | |
| 3,7 | | Empty | | | | |
| 3,8 | | Empty | | | | |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | | Empty | | | | |
| 4,7 | | Empty | | | | |
| 4,8 | | Empty | | | | |

## Key table: more

Ten folder keys: GTC at 1,2, V-SPEEDS to RADIOS at 1,4 to 1,8, SYSTEMS to LIGHTS at 2,2 to 2,5.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the main page | none | Back key |
| 1,2 | `GTC` | Folder | (Stream Deck) | Opens the child page **gtc** | none | Folder; the page's keys: "Key table: gtc" below |
| 1,3 | | Empty | | | | kept for a later page; no SDK or Working Title names for it yet ("Not on these pages, and why") |
| 1,4 | `V-SPEEDS` | Folder | (Stream Deck) | Opens the child page **vspeeds** | none | Folder; the page's keys: "Key table: vspeeds" below |
| 1,5 | `COM PAD` | Folder | (Stream Deck) | Opens the child page **compad** | none | Folder; the page's keys: "Key table: compad" below |
| 1,6 | `AUTOPILOT` | Folder | (Stream Deck) | Opens the child page **autopilot** | none | Folder; the page's keys: "Key table: autopilot" below |
| 1,7 | `XPDR` | Folder | (Stream Deck) | Opens the child page **xpdr** | none | Folder; the page's keys: "Key table: xpdr" below |
| 1,8 | `RADIOS` | Folder | (Stream Deck) | Opens the child page **radios** | none | Folder; the page's keys: "Key table: radios" below |
| 2,1 | | Empty | | | | |
| 2,2 | `SYSTEMS` | Folder | (Stream Deck) | Opens the child page **systems** | none | Folder; the page's keys: "Key table: systems" below |
| 2,3 | `ENGINE` | Folder | (Stream Deck) | Opens the child page **engine** | none | Folder; the page's keys: "Key table: engine" below |
| 2,4 | `ICE/ENV` | Folder | (Stream Deck) | Opens the child page **iceenv** | none | Folder; the page's keys: "Key table: iceenv" below |
| 2,5 | `LIGHTS` | Folder | (Stream Deck) | Opens the child page **lights** | none | Folder; the page's keys: "Key table: lights" below |
| 2,6 | | Empty | | | | kept for a later page; no SDK or Working Title names for it yet ("Not on these pages, and why") |
| 2,7 | | Empty | | | | kept for a later page; no SDK or Working Title names for it yet ("Not on these pages, and why") |
| 2,8 | | Empty | | | | kept for a later page; no SDK or Working Title names for it yet ("Not on these pages, and why") |
| 3,1 | | Empty | | | | |
| 3,2 | | Empty | | | | |
| 3,3 | | Empty | | | | |
| 3,4 | | Empty | | | | |
| 3,5 | | Empty | | | | |
| 3,6 | | Empty | | | | |
| 3,7 | | Empty | | | | |
| 3,8 | | Empty | | | | |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | | Empty | | | | |
| 4,7 | | Empty | | | | |
| 4,8 | | Empty | | | | |

## Key table: gtc

Two vertical GTCs (the touch controllers): GTC 1 in columns 2 to 4, GTC 2 in columns 6 to 8, each with its
outer and inner right knob, the knob's push and long push, the middle knob and its push, and the joystick's
turn and push. Every key sends one H-event of the Working Title G3000 list (WT-G3000H) per press and has no
light ("The GTC page"). Which GTC index is the pilot's is not known: 1 and 2 are the working values.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 |  | Back | (Stream Deck) | Returns to the more page | none | Back key |
| 1,2 | `GTC1 OUT-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_RightKnob_Large_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 1,3 | `GTC1 OUT+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_RightKnob_Large_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 1,4 | `GTC1 PUSH` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_RightKnob_Push` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 1,5 |  | Empty |  |  |  |  |
| 1,6 | `GTC2 OUT-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_RightKnob_Large_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 1,7 | `GTC2 OUT+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_RightKnob_Large_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 1,8 | `GTC2 PUSH` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_RightKnob_Push` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 2,1 |  | Empty |  |  |  |  |
| 2,2 | `GTC1 IN-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_RightKnob_Small_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 2,3 | `GTC1 IN+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_RightKnob_Small_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 2,4 | `GTC1 LONG` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_RightKnob_Push_Long` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 2,5 |  | Empty |  |  |  |  |
| 2,6 | `GTC2 IN-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_RightKnob_Small_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 2,7 | `GTC2 IN+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_RightKnob_Small_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 2,8 | `GTC2 LONG` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_RightKnob_Push_Long` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 3,1 |  | Empty |  |  |  |  |
| 3,2 | `GTC1 MID-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_MiddleKnob_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 3,3 | `GTC1 MID+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_MiddleKnob_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 3,4 | `GTC1 MID PUSH` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_MiddleKnob_Push` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 3,5 |  | Empty |  |  |  |  |
| 3,6 | `GTC2 MID-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_MiddleKnob_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 3,7 | `GTC2 MID+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_MiddleKnob_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 3,8 | `GTC2 MID PUSH` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_MiddleKnob_Push` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 4,1 |  | Empty |  |  |  |  |
| 4,2 | `GTC1 RNG-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_Joystick_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 4,3 | `GTC1 RNG+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_Joystick_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 4,4 | `GTC1 JOY PUSH` | Simple Button | T7 | `H:AS3000_TSC_Vertical_1_Joystick_Push` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 4,5 |  | Empty |  |  |  |  |
| 4,6 | `GTC2 RNG-` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_Joystick_DEC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 4,7 | `GTC2 RNG+` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_Joystick_INC` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |
| 4,8 | `GTC2 JOY PUSH` | Simple Button | T7 | `H:AS3000_TSC_Vertical_2_Joystick_Push` [WT-G3000H; README 2.1.1] | none (an H-event can't be read) | fixed image |

## Key table: vspeeds

The CJ4's V-speeds page ([cj4.md](cj4.md), "Key table: vspeeds"), the C172's readouts with the SimVars' own
values in the Longitude. Whether they hold the Longitude's speeds is a test item.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `VS0` | Display Value | T3 | none | `(A:DESIGN SPEED VS0, knots)` [SDK-FMV, SDK-UNITS] | Format `1.0` |
| 1,3 | `VS1` | Display Value | T3 | none | `(A:DESIGN SPEED VS1, knots)` [SDK-FMV, SDK-UNITS] | Format `1.0` |
| 1,4 | `VR` | Display Value | T3 | none | `(A:DESIGN SPEED MIN ROTATION, knots)` [SDK-FMV, SDK-UNITS] | Format `1.0` |
| 1,5 | | Empty | | | | Vx: no SimVar in the MSFS 2024 SDK |
| 1,6 | `CLIMB` | Display Value | T3 | none | `(A:DESIGN SPEED CLIMB, knots)` [SDK-FMV, SDK-UNITS] | Format `1.0` |
| 1,7 | | Empty | | | | |
| 1,8 | | Empty | | | | |
| 2,1 | | Empty | | | | |
| 2,2 | `CRUISE` | Display Value | T3 | none | `(A:DESIGN SPEED VC, knots)` [SDK-FMV, SDK-UNITS] | Format `1.0` |
| 2,3 | | Empty | | | | Vno: no SimVar in the MSFS 2024 SDK |
| 2,4 | `VNE` | Display Value | T3 | none | `(A:REFERENCE SPEED MAX IAS, knots)` [SDK-FMV, SDK-UNITS] | Format `1.0` |
| 2,5 | `VFE` | Display Value | T3 | none | `(A:FLAPS CURRENT SPEED LIMITATION, knots)` [SDK-CTLV, SDK-UNITS] | Format `1.0` |
| 2,6 | | Empty | | | | |
| 2,7 | | Empty | | | | |
| 2,8 | | Empty | | | | |
| 3,1 | | Empty | | | | |
| 3,2 | | Empty | | | | |
| 3,3 | | Empty | | | | |
| 3,4 | | Empty | | | | |
| 3,5 | | Empty | | | | |
| 3,6 | | Empty | | | | |
| 3,7 | | Empty | | | | |
| 3,8 | | Empty | | | | |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | | Empty | | | | |
| 4,7 | | Empty | | | | |
| 4,8 | | Empty | | | | |

## Key table: simrate

The CJ4's sim rate page, the C172's ([phase2-sim-rate.md](phase2-sim-rate.md)).

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the main page | none | Back key |
| 1,2 | `1X` | Dynamic Button | T2 | `lua:XL24-SIMRATE:SET(1)` (steps `K:SIM_RATE_INCR` / `K:SIM_RATE_DECR`) [README 2.1.1 LUAFUNC, 3.5.1; SDK-MISCE; P2-6 route ruling] | `(A:SIMULATION RATE, number)` [SDK-ENVV, PD-SRC] | On/Off image: On `1`, Off `2` |
| 1,3 | `SLOWER` | Simple Button | T5 | `K:SIM_RATE_DECR` [SDK-MISCE] | none | fixed image |
| 1,4 | `RATE` | Display Value | T3 | Main `K:SIM_RATE_INCR`, Second (long press) `K:SIM_RATE_DECR` [SDK-MISCE, README 2.1] | `(A:SIMULATION RATE, number)` [SDK-ENVV, PD-SRC] | Format `1.2` |
| 1,5 | `FASTER` | Simple Button | T5 | `K:SIM_RATE_INCR` [SDK-MISCE] | none | fixed image |
| 1,6 | | Empty | | | | |
| 1,7 | | Empty | | | | |
| 1,8 | | Empty | | | | |
| 2,1 | | Empty | | | | |
| 2,2 | | Empty | | | | |
| 2,3 | | Empty | | | | |
| 2,4 | | Empty | | | | |
| 2,5 | | Empty | | | | |
| 2,6 | | Empty | | | | |
| 2,7 | | Empty | | | | |
| 2,8 | | Empty | | | | |
| 3,1 | | Empty | | | | |
| 3,2 | | Empty | | | | |
| 3,3 | | Empty | | | | |
| 3,4 | | Empty | | | | |
| 3,5 | | Empty | | | | |
| 3,6 | | Empty | | | | |
| 3,7 | | Empty | | | | |
| 3,8 | | Empty | | | | |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | | Empty | | | | |
| 4,7 | | Empty | | | | |
| 4,8 | | Empty | | | | |

## Key table: compad

The CJ4's COM pad page ([cj4.md](cj4.md), "Key table: compad" and "COM pad: centered text and press
feedback"), key for key: the VisionJet's COM pad with the C172's positions and commands. The digit, CLR and
ENT keys are T8L. Opened from MORE 1,5, so its back key returns to the MORE page.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `COM1` | COM Radio | T4 | `K:COM_STBY_RADIO_SWAP` [SDK-RADE] | Active `(A:COM ACTIVE FREQUENCY:1, MHz)`, Standby `(A:COM STANDBY FREQUENCY:1, MHz)` [SDK-RADV] | Format `3` |
| 1,3 | `ENTRY` | Display Value | T3 | none | `X:XL24_COMPAD_ENTRY` [README 2.1.1 INTERNAL; written by the script] | the typed digits as text, e.g. `118.5__`; Format empty |
| 1,4 | | Empty | | | | |
| 1,5 | | Empty | | | | |
| 1,6 | `7` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(7)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_7` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 1,7 | `8` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(8)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_8` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 1,8 | `9` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(9)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_9` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 2,1 | | Empty | | | | |
| 2,2 | `STBY ID` | Display Value | T3 | none | `(A:COM STANDBY FREQ IDENT:1, String)` [SDK-RADV; PD-SRC string A-Var] | the station ident as text; Format empty |
| 2,3 | | Empty | | | | |
| 2,4 | | Empty | | | | |
| 2,5 | | Empty | | | | |
| 2,6 | `4` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(4)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_4` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 2,7 | `5` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(5)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_5` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 2,8 | `6` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(6)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_6` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 3,1 | | Empty | | | | |
| 3,2 | | Empty | | | | |
| 3,3 | | Empty | | | | |
| 3,4 | | Empty | | | | |
| 3,5 | | Empty | | | | |
| 3,6 | `1` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(1)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_1` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 3,7 | `2` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(2)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_2` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 3,8 | `3` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(3)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_3` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | `CLR` | Dynamic Button | T8L | Main `lua:XL24-COMPAD:BACK`, Second (long press) `lua:XL24-COMPAD:CLEAR` [README 2.1.1 LUAFUNC, 2.1] | `X:XL24_COMPAD_LIT_CLR` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after a press that removed a digit |
| 4,7 | `0` | Dynamic Button | T8L | `lua:XL24-COMPAD:DIGIT(0)` [README 2.1.1 LUAFUNC] | `X:XL24_COMPAD_LIT_0` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 0.25 s after the script took the digit |
| 4,8 | `ENT` | Dynamic Button | T8L | Main `lua:XL24-COMPAD:ENTER`, Second (long press) `lua:XL24-COMPAD:ENTER_SWAP` [README 2.1.1 LUAFUNC, 2.1] | `X:XL24_COMPAD_LIT_ENT` [README 2.1.1 INTERNAL; written by the script] | title in the middle; image map: none at `0`, green (`Images/XL24-PadLit.png`) at `1`, for 1 s after the sim read back the sent frequency (COM1 standby; on a long press COM1 active) |

## Key table: autopilot

The CJ4's autopilot page ([cj4.md](cj4.md), "Key table: autopilot"): standard SDK mode keys (SDK-APE) with the
SimVar each mode reads (SDK-APV), the step keys in rows 2 and 4 (H1, by `XL24-LONG.lua`) and their readouts
in row 3. New: A/T at 4,7 with the standard autothrottle arm event, as the VisionJet had it first. 1,8 (VNAV)
and 4,8 (AP DISC) are empty ("Not on these pages, and why").

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `AP` | Dynamic Button | T2 | `K:AP_MASTER` [SDK-APE] | `(A:AUTOPILOT MASTER, Bool)` [SDK-APV] | On/Off image |
| 1,3 | `FD` | Dynamic Button | T2 | `K:TOGGLE_FLIGHT_DIRECTOR` [SDK-APE] | `(A:AUTOPILOT FLIGHT DIRECTOR ACTIVE, Bool)` [SDK-APV] | On/Off image |
| 1,4 | `HDG` | Dynamic Button | T2 | `K:AP_HDG_HOLD` [SDK-APE] | `(A:AUTOPILOT HEADING LOCK, Bool)` [SDK-APV] | On/Off image |
| 1,5 | `NAV` | Dynamic Button | T2 | `K:AP_NAV1_HOLD` [SDK-APE] | `(A:AUTOPILOT NAV1 LOCK, Bool)` [SDK-APV] | On/Off image |
| 1,6 | `APR` | Dynamic Button | T2 | `K:AP_APR_HOLD` [SDK-APE] | `(A:AUTOPILOT APPROACH HOLD, Bool)` [SDK-APV] | On/Off image |
| 1,7 | `BC` | Dynamic Button | T2 | `K:AP_BC_HOLD` [SDK-APE] | `(A:AUTOPILOT BACKCOURSE HOLD, Bool)` [SDK-APV] | On/Off image |
| 1,8 | | Empty | | | | VNAV: no 2024 VNAV event found (SDK-APE); the Longitude's input event once its list is known ("Not on these pages, and why") |
| 2,1 | `ALT` | Dynamic Button | T2 | `K:AP_ALT_HOLD` [SDK-APE] | `(A:AUTOPILOT ALTITUDE LOCK, Bool)` [SDK-APV] | On/Off image |
| 2,2 | `HDG+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(1)` key down, `lua:XL24-LONG:RELEASE(1)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:HEADING_BUG_INC` [SDK-APE] | none (HDG BUG at 3,2 shows the result) | fixed image |
| 2,3 | `CRS+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(3)` key down, `lua:XL24-LONG:RELEASE(3)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:VOR1_OBI_INC` [SDK-RADE] | none (CRS1 at 3,3 shows the result) | fixed image |
| 2,4 | `ALT+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(5)` key down, `lua:XL24-LONG:RELEASE(5)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AP_ALT_VAR_INC` [SDK-APE] | none (ALT SEL at 3,4 shows the result) | fixed image |
| 2,5 | `VS+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(7)` key down, `lua:XL24-LONG:RELEASE(7)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AP_VS_VAR_INC` [SDK-APE] | none (VS TGT at 3,5 shows the result) | fixed image |
| 2,6 | `SPD+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(9)` key down, `lua:XL24-LONG:RELEASE(9)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AP_SPD_VAR_INC` [SDK-APE] | none (SPD TGT at 3,6 shows the result) | fixed image |
| 2,7 | `YD` | Dynamic Button | T2 | `K:YAW_DAMPER_TOGGLE` [SDK-APE] | `(A:AUTOPILOT YAW DAMPER, Bool)` [SDK-APV] | On/Off image |
| 2,8 | `BANK` | Display Value | T3 | Main `K:AP_MAX_BANK_INC`, Second (long press) `K:AP_MAX_BANK_DEC` [SDK-APE, README 2.1] | `(A:AUTOPILOT MAX BANK ID, number)` [SDK-APV] | Format `1.0` |
| 3,1 | `VS` | Dynamic Button | T2 | `K:AP_VS_HOLD` [SDK-APE] | `(A:AUTOPILOT VERTICAL HOLD, Bool)` [SDK-APV] | On/Off image |
| 3,2 | `HDG BUG` | Display Value | T3 | none | `(A:AUTOPILOT HEADING LOCK DIR, Degrees)` [SDK-APV] | Format `3.0:%s°` |
| 3,3 | `CRS1` | Display Value | T3 | none | `(A:NAV OBS:1, Degrees)` [SDK-RADV] | Format `3.0:%s°` |
| 3,4 | `ALT SEL` | Display Value | T3 | none | `(A:AUTOPILOT ALTITUDE LOCK VAR, Feet)` [SDK-APV] | Format `1.0` |
| 3,5 | `VS TGT` | Display Value | T3 | none | `(A:AUTOPILOT VERTICAL HOLD VAR, Feet/minute)` [SDK-APV] | Format `1.0` |
| 3,6 | `SPD TGT` | Display Value | T3 | none | `(A:AUTOPILOT AIRSPEED HOLD VAR, Knots)` [SDK-APV] | Format `1.0` |
| 3,7 | `MACH TGT` | Display Value | T3 | none | `(A:AUTOPILOT MACH HOLD VAR, number)` [SDK-APV] | Format `1.2` |
| 3,8 | `IAS/MACH` | Dynamic Button | T2 | `K:AP_MANAGED_SPEED_IN_MACH_TOGGLE` [SDK-APE] | `(A:AUTOPILOT MANAGED SPEED IN MACH, Bool)` [SDK-APV] | On/Off image |
| 4,1 | `FLC` | Dynamic Button | T2 | `K:FLIGHT_LEVEL_CHANGE` [SDK-APE] | `(A:AUTOPILOT FLIGHT LEVEL CHANGE, Bool)` [SDK-APV] | On/Off image |
| 4,2 | `HDG-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(2)` key down, `lua:XL24-LONG:RELEASE(2)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:HEADING_BUG_DEC` [SDK-APE] | none (HDG BUG at 3,2 shows the result) | fixed image |
| 4,3 | `CRS-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(4)` key down, `lua:XL24-LONG:RELEASE(4)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:VOR1_OBI_DEC` [SDK-RADE] | none (CRS1 at 3,3 shows the result) | fixed image |
| 4,4 | `ALT-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(6)` key down, `lua:XL24-LONG:RELEASE(6)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AP_ALT_VAR_DEC` [SDK-APE] | none (ALT SEL at 3,4 shows the result) | fixed image |
| 4,5 | `VS-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(8)` key down, `lua:XL24-LONG:RELEASE(8)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AP_VS_VAR_DEC` [SDK-APE] | none (VS TGT at 3,5 shows the result) | fixed image |
| 4,6 | `SPD-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(10)` key down, `lua:XL24-LONG:RELEASE(10)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:AP_SPD_VAR_DEC` [SDK-APE] | none (SPD TGT at 3,6 shows the result) | fixed image |
| 4,7 | `A/T` | Dynamic Button | T2 | `K:AUTO_THROTTLE_ARM` [SDK-APE] | `(A:AUTOPILOT THROTTLE ARM, Bool)` [SDK-APV] | On/Off image |
| 4,8 | | Empty | | | | AP DISC: no sourced event chosen; later ("Not on these pages, and why") |

## Key table: xpdr

The CJ4's transponder page, the C172's ([phase3-transponder.md](phase3-transponder.md)), including its writes
to the transponder state.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `XPDR` | Display Value | T3 | none | `(A:TRANSPONDER CODE:1, Bco16)` [SDK-RADV] | Decode BCD, Format `4.0` |
| 1,3 | `ENTRY` | Display Value | T3 | none | `X:XL24_XPDRPAD_ENTRY` [README 2.1.1 INTERNAL; written by the script] | the typed digits as text, e.g. `12__`; Format empty |
| 1,4 | `MODE` | Display Value | T3 | none | `(A:TRANSPONDER STATE:1, Enum)` [SDK-RADV] | Mappings `0=OFF:1=STBY:2=TEST:3=ON:4=ALT:5=GND` |
| 1,5 | | Empty | | | | |
| 1,6 | `7` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(7)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 1,7 | | Empty | | | | no key 8 (codes use 0-7) |
| 1,8 | | Empty | | | | no key 9 (codes use 0-7) |
| 2,1 | | Empty | | | | |
| 2,2 | `STBY` | Dynamic Button | T6 | `(A:TRANSPONDER STATE:1, Enum)`, On `$=1` / Off `` [SDK-RADV, README 2.1.1, 2.1.2] | `(A:TRANSPONDER STATE:1, Enum)` [SDK-RADV] | On/Off image: On `1`, Off `4` |
| 2,3 | `ON` | Dynamic Button | T6 | `(A:TRANSPONDER STATE:1, Enum)`, On `$=3` / Off `` [SDK-RADV, README 2.1.1, 2.1.2] | `(A:TRANSPONDER STATE:1, Enum)` [SDK-RADV] | On/Off image: On `3`, Off `1` |
| 2,4 | `ALT` | Dynamic Button | T6 | `(A:TRANSPONDER STATE:1, Enum)`, On `$=4` / Off `` [SDK-RADV, README 2.1.1, 2.1.2] | `(A:TRANSPONDER STATE:1, Enum)` [SDK-RADV] | On/Off image: On `4`, Off `1` |
| 2,5 | | Empty | | | | |
| 2,6 | `4` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(4)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 2,7 | `5` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(5)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 2,8 | `6` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(6)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 3,1 | | Empty | | | | |
| 3,2 | `IDENT` | Dynamic Button | T2 | `K:XPNDR_IDENT_ON` [SDK-RADE] | `(A:TRANSPONDER IDENT:1, Bool)` [SDK-RADV] | On/Off image |
| 3,3 | `VFR` | Simple Button | T5 | `K:XPNDR_SET:4608` [SDK-RADE] | none | fixed image |
| 3,4 | | Empty | | | | |
| 3,5 | | Empty | | | | |
| 3,6 | `1` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(1)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 3,7 | `2` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(2)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 3,8 | `3` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(3)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | `CLR` | Simple Button | T8 | Main `lua:XL24-XPDRPAD:BACK`, Second (long press) `lua:XL24-XPDRPAD:CLEAR` [README 2.1.1 LUAFUNC, 2.1] | none | fixed image |
| 4,7 | `0` | Simple Button | T8 | `lua:XL24-XPDRPAD:DIGIT(0)` [README 2.1.1 LUAFUNC] | none | fixed image |
| 4,8 | `ENT` | Simple Button | T8 | `lua:XL24-XPDRPAD:ENTER` [README 2.1.1 LUAFUNC] | none (XPDR at 1,2 shows the result) | fixed image |

## Key table: radios

The CJ4's radios page ([cj4.md](cj4.md), "Key table: radios"): NAV1, NAV2 and COM2 with their step keys, the
BARO column and the two transmitter keys. The step keys call this profile's `XL24-LONG.lua`. BARO 1,8 is a
readout without a press (main 3,6 has the press and the long press). In the Longitude the GTC holds the
radios; whether these standard events reach them is a test item.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `NAV1` | COM Radio | T4 | `K:NAV1_RADIO_SWAP` [SDK-RADE] | Active `(A:NAV ACTIVE FREQUENCY:1, MHz)`, Standby `(A:NAV STANDBY FREQUENCY:1, MHz)` [SDK-RADV] | Format `2` |
| 1,3 | `NAV1 ID` | Display Value | T3 | none | `(A:NAV IDENT:1, String)` [SDK-RADV] | the station ident as text; Format empty |
| 1,4 | `NAV2` | COM Radio | T4 | `K:NAV2_RADIO_SWAP` [SDK-RADE] | Active `(A:NAV ACTIVE FREQUENCY:2, MHz)`, Standby `(A:NAV STANDBY FREQUENCY:2, MHz)` [SDK-RADV] | Format `2` |
| 1,5 | `NAV2 ID` | Display Value | T3 | none | `(A:NAV IDENT:2, String)` [SDK-RADV] | the station ident as text; Format empty |
| 1,6 | `COM2` | COM Radio | T4 | `K:COM2_RADIO_SWAP` [SDK-RADE] | Active `(A:COM ACTIVE FREQUENCY:2, MHz)`, Standby `(A:COM STANDBY FREQUENCY:2, MHz)` [SDK-RADV] | Format `3` |
| 1,7 | `COM2 ID` | Display Value | T3 | none | `(A:COM ACTIVE FREQ IDENT:2, String)` [SDK-RADV] | the station ident as text; Format empty |
| 1,8 | `BARO` | Display Value | T3 | none | `(A:KOHLSMAN SETTING HG:1, inHg)` [SDK-SYSV] | Format `2.2` |
| 2,1 | | Empty | | | | |
| 2,2 | `MHZ+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(13)` key down, `lua:XL24-LONG:RELEASE(13)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV1_RADIO_WHOLE_INC` [SDK-RADE] | none | fixed image |
| 2,3 | `KHZ+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(14)` key down, `lua:XL24-LONG:RELEASE(14)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV1_RADIO_FRACT_INC` [SDK-RADE] | none | fixed image |
| 2,4 | `MHZ+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(15)` key down, `lua:XL24-LONG:RELEASE(15)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV2_RADIO_WHOLE_INC` [SDK-RADE] | none | fixed image |
| 2,5 | `KHZ+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(16)` key down, `lua:XL24-LONG:RELEASE(16)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV2_RADIO_FRACT_INC` [SDK-RADE] | none | fixed image |
| 2,6 | `MHZ+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(17)` key down, `lua:XL24-LONG:RELEASE(17)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:COM2_RADIO_WHOLE_INC` [SDK-RADE] | none | fixed image |
| 2,7 | `KHZ+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(18)` key down, `lua:XL24-LONG:RELEASE(18)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:COM2_RADIO_FRACT_INC` [SDK-RADE] | none | fixed image |
| 2,8 | `BARO+` | Simple Button | H1 | `lua:XL24-LONG:HOLD(11)` key down, `lua:XL24-LONG:RELEASE(11)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:KOHLSMAN_INC` [SDK-INSTE; weak, as visionjet-sf50.md] | none (1,8 shows the result) | fixed image |
| 3,1 | | Empty | | | | |
| 3,2 | `MHZ-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(19)` key down, `lua:XL24-LONG:RELEASE(19)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV1_RADIO_WHOLE_DEC` [SDK-RADE] | none | fixed image |
| 3,3 | `KHZ-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(20)` key down, `lua:XL24-LONG:RELEASE(20)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV1_RADIO_FRACT_DEC` [SDK-RADE] | none | fixed image |
| 3,4 | `MHZ-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(21)` key down, `lua:XL24-LONG:RELEASE(21)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV2_RADIO_WHOLE_DEC` [SDK-RADE] | none | fixed image |
| 3,5 | `KHZ-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(22)` key down, `lua:XL24-LONG:RELEASE(22)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:NAV2_RADIO_FRACT_DEC` [SDK-RADE] | none | fixed image |
| 3,6 | `MHZ-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(23)` key down, `lua:XL24-LONG:RELEASE(23)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:COM2_RADIO_WHOLE_DEC` [SDK-RADE] | none | fixed image |
| 3,7 | `KHZ-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(24)` key down, `lua:XL24-LONG:RELEASE(24)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:COM2_RADIO_FRACT_DEC` [SDK-RADE] | none | fixed image |
| 3,8 | `BARO-` | Simple Button | H1 | `lua:XL24-LONG:HOLD(12)` key down, `lua:XL24-LONG:RELEASE(12)` key up (Hold Switch) [README 2.1.1 LUAFUNC, 2.1.2; PD-HOLD]; the script sends `K:KOHLSMAN_DEC` [SDK-INSTE; weak, as visionjet-sf50.md] | none (1,8 shows the result) | fixed image |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | `MIC1` | Dynamic Button | T2 | `K:PILOT_TRANSMITTER_SET:0` [SDK-RADE] | `(A:COM TRANSMIT:1, Bool)` [SDK-RADV] | On/Off image |
| 4,7 | `MIC2` | Dynamic Button | T2 | `K:PILOT_TRANSMITTER_SET:1` [SDK-RADE] | `(A:COM TRANSMIT:2, Bool)` [SDK-RADV] | On/Off image |
| 4,8 | | Empty | | | | |

## Key table: systems

The Longitude's electrical row: two batteries (BAT L and BAT R by the battery index 1 and 2),
the generators as on the CJ4, AVIONICS as a readout, the APU generator and external power by their standard
events. Row 2: the CJ4's electrical and hydraulic readouts, the APU's rpm and the APU START and APU OFF keys,
which act on a long press only ("Guarded keys"). Row 3: the CJ4's fuel transfer readout and two fuel pump
keys.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `BAT L` | Dynamic Button | T2 | `K:TOGGLE_MASTER_BATTERY:1` [SDK-ELECE] | `(A:ELECTRICAL MASTER BATTERY:1, Bool)` [SDK-ELECV] | On/Off image |
| 1,3 | `BAT R` | Dynamic Button | T2 | `K:TOGGLE_MASTER_BATTERY:2` [SDK-ELECE] | `(A:ELECTRICAL MASTER BATTERY:2, Bool)` [SDK-ELECV] | On/Off image |
| 1,4 | `GEN L` | Dynamic Button | T2 | `K:TOGGLE_ALTERNATOR1` [SDK-ELECE] | `(A:GENERAL ENG MASTER ALTERNATOR:1, Bool)` [SDK-ENGV] | On/Off image |
| 1,5 | `GEN R` | Dynamic Button | T2 | `K:TOGGLE_ALTERNATOR2` [SDK-ELECE] | `(A:GENERAL ENG MASTER ALTERNATOR:2, Bool)` [SDK-ENGV] | On/Off image |
| 1,6 | `AVIONICS` | Display Value | T3 | none | `(A:AVIONICS MASTER SWITCH:1, Bool)` [SDK-SYSV] | Mappings `0=OFF:1=ON` |
| 1,7 | `APU GEN` | Dynamic Button | T2 | `K:APU_GENERATOR_SWITCH_TOGGLE:1` [SDK-ELECE] | `(A:APU GENERATOR SWITCH:1, Bool)` [SDK-ELECV] | On/Off image |
| 1,8 | `EXT PWR` | Dynamic Button | T2 | `K:TOGGLE_EXTERNAL_POWER` [SDK-ELECE] | `(A:EXTERNAL POWER ON:1, Bool)` [SDK-ELECV] | On/Off image |
| 2,1 |  | Empty |  |  |  |  |
| 2,2 | `BUS V` | Display Value | T3 | none | `(A:ELECTRICAL MAIN BUS VOLTAGE:1, Volts)` [SDK-ELECV] | Format `2.1` |
| 2,3 | `BATT A` | Display Value | T3 | none | `(A:ELECTRICAL BATTERY LOAD:1, Amperes)` [SDK-ELECV] | Format `1.1` |
| 2,4 | `HYD PSI` | Display Value | T3 | none | `(A:HYDRAULIC PRESSURE:1, psi)` [SDK-SYSV] | Format `1.0` |
| 2,5 | `APU %` | Display Value | T3 | none | `(A:APU PCT RPM, Percent)` [SDK-ELECV, SDK-UNITS] | Format `1.0` |
| 2,6 | `APU START` | Dynamic Button | GL | none on a short press; Second (long press) `K:APU_STARTER` [SDK-ELECE; README 2.1] | `(A:APU SWITCH, Bool)` [SDK-ELECV] | On/Off image |
| 2,7 | `APU OFF` | Dynamic Button | GL | none on a short press; Second (long press) `K:APU_OFF_SWITCH` [SDK-ELECE; README 2.1] | `(A:APU SWITCH, Bool)` [SDK-ELECV] | On/Off image |
| 2,8 |  | Empty |  |  |  |  |
| 3,1 |  | Empty |  |  |  |  |
| 3,2 | `XFER` | Display Value | T3 | none | `(A:FUEL CROSS FEED, Enum)` [SDK-FUELV] | Format `1.0` |
| 3,3 | `PUMP L` | Dynamic Button | T2 | `K:TOGGLE_ELECT_FUEL_PUMP1` [SDK-ENGE] | `(A:GENERAL ENG FUEL PUMP SWITCH:1, Bool)` [SDK-ENGV] | On/Off image |
| 3,4 | `PUMP R` | Dynamic Button | T2 | `K:TOGGLE_ELECT_FUEL_PUMP2` [SDK-ENGE] | `(A:GENERAL ENG FUEL PUMP SWITCH:2, Bool)` [SDK-ENGV] | On/Off image |
| 3,5 |  | Empty |  |  |  |  |
| 3,6 |  | Empty |  |  |  |  |
| 3,7 |  | Empty |  |  |  |  |
| 3,8 |  | Empty |  |  |  |  |
| 4,1 |  | Empty |  |  |  |  |
| 4,2 |  | Empty |  |  |  |  |
| 4,3 |  | Empty |  |  |  |  |
| 4,4 |  | Empty |  |  |  |  |
| 4,5 |  | Empty |  |  |  |  |
| 4,6 |  | Empty |  |  |  |  |
| 4,7 |  | Empty |  |  |  |  |
| 4,8 |  | Empty |  |  |  |  |

## Key table: engine

The CJ4's engine readouts: engine 1 (left) in rows 1 and 3, engine 2 (right) in rows 2 and 4, the fuel
quantities at 3,6 to 3,8. New: AUTO START and AUTO STOP at 4,6 and 4,7, the sim's auto start and auto
shutdown events, on a long press only ("Guarded keys"). Their light is engine 1's combustion.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `N1 L` | Display Value | T3 | none | `(A:TURB ENG N1:1, Percent)` [SDK-ENGV] | Format `1.1` |
| 1,3 | `N2 L` | Display Value | T3 | none | `(A:TURB ENG N2:1, Percent)` [SDK-ENGV] | Format `1.1` |
| 1,4 | `ITT L` | Display Value | T3 | none | `(A:TURB ENG ITT:1, Celsius)` [SDK-ENGV] | Format `1.0` |
| 1,5 | `FF L` | Display Value | T3 | none | `(A:TURB ENG FUEL FLOW PPH:1, Pounds per hour)` [SDK-ENGV] | Format `1.0` |
| 1,6 | `OIL P L` | Display Value | T3 | none | `(A:GENERAL ENG OIL PRESSURE:1, psi)` [SDK-ENGV] | Format `1.0` |
| 1,7 | `OIL T L` | Display Value | T3 | none | `(A:GENERAL ENG OIL TEMPERATURE:1, fahrenheit)` [SDK-ENGV] | Format `1.0` |
| 1,8 | | Empty | | | | |
| 2,1 | | Empty | | | | |
| 2,2 | `N1 R` | Display Value | T3 | none | `(A:TURB ENG N1:2, Percent)` [SDK-ENGV] | Format `1.1` |
| 2,3 | `N2 R` | Display Value | T3 | none | `(A:TURB ENG N2:2, Percent)` [SDK-ENGV] | Format `1.1` |
| 2,4 | `ITT R` | Display Value | T3 | none | `(A:TURB ENG ITT:2, Celsius)` [SDK-ENGV] | Format `1.0` |
| 2,5 | `FF R` | Display Value | T3 | none | `(A:TURB ENG FUEL FLOW PPH:2, Pounds per hour)` [SDK-ENGV] | Format `1.0` |
| 2,6 | `OIL P R` | Display Value | T3 | none | `(A:GENERAL ENG OIL PRESSURE:2, psi)` [SDK-ENGV] | Format `1.0` |
| 2,7 | `OIL T R` | Display Value | T3 | none | `(A:GENERAL ENG OIL TEMPERATURE:2, fahrenheit)` [SDK-ENGV] | Format `1.0` |
| 2,8 | | Empty | | | | |
| 3,1 | | Empty | | | | |
| 3,2 | `START L` | Display Value | T3 | none | `(A:GENERAL ENG STARTER:1, Bool)` [SDK-ENGV] | Mappings `0=OFF:1=ON` |
| 3,3 | `RUN L` | Display Value | T3 | none | `(A:GENERAL ENG COMBUSTION:1, Bool)` [SDK-ENGV] | Mappings `0=OFF:1=RUN` |
| 3,4 | `IGN L` | Display Value | T3 | none | `(A:TURB ENG IGNITION SWITCH EX1:1, Enum)` [SDK-ENGV] | Format `1.0` |
| 3,5 | | Empty | | | | |
| 3,6 | `FUEL L` | Display Value | T3 | none | `(A:FUEL TANK LEFT MAIN QUANTITY, Gallons)` [SDK-FUELV] | Format `1.0` |
| 3,7 | `FUEL R` | Display Value | T3 | none | `(A:FUEL TANK RIGHT MAIN QUANTITY, Gallons)` [SDK-FUELV] | Format `1.0` |
| 3,8 | `FUEL TOT` | Display Value | T3 | none | `(A:FUEL TOTAL QUANTITY, Gallons)` [SDK-FUELV] | Format `1.0` |
| 4,1 | | Empty | | | | |
| 4,2 | `START R` | Display Value | T3 | none | `(A:GENERAL ENG STARTER:2, Bool)` [SDK-ENGV] | Mappings `0=OFF:1=ON` |
| 4,3 | `RUN R` | Display Value | T3 | none | `(A:GENERAL ENG COMBUSTION:2, Bool)` [SDK-ENGV] | Mappings `0=OFF:1=RUN` |
| 4,4 | `IGN R` | Display Value | T3 | none | `(A:TURB ENG IGNITION SWITCH EX1:2, Enum)` [SDK-ENGV] | Format `1.0` |
| 4,5 | | Empty | | | | |
| 4,6 | `AUTO START` | Dynamic Button | GL | none on a short press; Second (long press) `K:ENGINE_AUTO_START` [SDK-ENGE; README 2.1] | `(A:GENERAL ENG COMBUSTION:1, Bool)` [SDK-ENGV] | On/Off image |
| 4,7 | `AUTO STOP` | Dynamic Button | GL | none on a short press; Second (long press) `K:ENGINE_AUTO_SHUTDOWN` [SDK-ENGE; README 2.1] | `(A:GENERAL ENG COMBUSTION:1, Bool)` [SDK-ENGV] | On/Off image |
| 4,8 | | Empty | | | | |

## Key table: iceenv

The CJ4's page: ice protection keys in row 1 (standard events), pressurization readouts in row 3. WING/STAB
works the structural deice as one; a separate stabilizer key and the two pitot heat keys come later.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `ENG AI L` | Dynamic Button | T2 | `K:ANTI_ICE_TOGGLE_ENG1` [SDK-ENGE] | `(A:ENG ANTI ICE:1, Bool)` [SDK-ENGV] | On/Off image |
| 1,3 | `ENG AI R` | Dynamic Button | T2 | `K:ANTI_ICE_TOGGLE_ENG2` [SDK-ENGE] | `(A:ENG ANTI ICE:2, Bool)` [SDK-ENGV] | On/Off image |
| 1,4 | `WING/STAB` | Dynamic Button | T2 | `K:TOGGLE_STRUCTURAL_DEICE` [SDK-AMISCE] | `(A:STRUCTURAL DEICE SWITCH, Bool)` [SDK-SYSV] | On/Off image |
| 1,5 | `WSHLD` | Dynamic Button | T2 | `K:WINDSHIELD_DEICE_TOGGLE` [SDK-AMISCE] | `(A:WINDSHIELD DEICE SWITCH, Bool)` [SDK-SYSV] | On/Off image |
| 1,6 | | Empty | | | | P/S L: the left pitot heat has no name until the Longitude's input event list (the SDK's pitot heat has no side) |
| 1,7 | | Empty | | | | P/S R: the right pitot heat has no name until the Longitude's input event list |
| 1,8 | | Empty | | | | |
| 2,1 | | Empty | | | | |
| 2,2 | | Empty | | | | |
| 2,3 | | Empty | | | | |
| 2,4 | | Empty | | | | |
| 2,5 | | Empty | | | | |
| 2,6 | | Empty | | | | |
| 2,7 | | Empty | | | | |
| 2,8 | | Empty | | | | |
| 3,1 | | Empty | | | | |
| 3,2 | | Empty | | | | kept empty as on the CJ4's page; no sourced name for the Longitude |
| 3,3 | `CAB ALT` | Display Value | T3 | none | `(A:PRESSURIZATION CABIN ALTITUDE, Feet)` [SDK-SYSV] | Format `1.0` |
| 3,4 | `CAB RATE` | Display Value | T3 | none | `(A:PRESSURIZATION CABIN ALTITUDE RATE, Feet/minute)` [SDK-SYSV] | Format `1.0` |
| 3,5 | `DIFF` | Display Value | T3 | none | `(A:PRESSURIZATION PRESSURE DIFFERENTIAL, psi)` [SDK-SYSV] | Format `1.1` |
| 3,6 | `DUMP` | Display Value | T3 | none | `(A:PRESSURIZATION DUMP SWITCH, Bool)` [SDK-SYSV] | Mappings `0=OFF:1=ON` |
| 3,7 | | Empty | | | | |
| 3,8 | | Empty | | | | |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | | Empty | | | | |
| 4,7 | | Empty | | | | |
| 4,8 | | Empty | | | | |

## Key table: lights

The CJ4's lights page plus LOGO at 1,4. Which of these lights the Longitude has and whether its switches
take the standard events is a test item.

| Pos | Title | Action | Template | Command [source] | Read [source] | Display |
|---|---|---|---|---|---|---|
| 1,1 | | Back | (Stream Deck) | Returns to the MORE page | none | Back key |
| 1,2 | `RECOG` | Dynamic Button | T2 | `K:TOGGLE_RECOGNITION_LIGHTS` [SDK-ELECE] | `(A:LIGHT RECOGNITION, Bool)` [SDK-SYSV] | On/Off image |
| 1,3 | `WING` | Dynamic Button | T2 | `K:TOGGLE_WING_LIGHTS` [SDK-ELECE] | `(A:LIGHT WING, Bool)` [SDK-SYSV] | On/Off image |
| 1,4 | `LOGO` | Dynamic Button | T2 | `K:TOGGLE_LOGO_LIGHTS` [SDK-ELECE] | `(A:LIGHT LOGO, Bool)` [SDK-SYSV] | On/Off image |
| 1,5 | | Empty | | | | |
| 1,6 | | Empty | | | | |
| 1,7 | | Empty | | | | |
| 1,8 | | Empty | | | | |
| 2,1 | | Empty | | | | |
| 2,2 | `BELTS` | Dynamic Button | T2 | `K:CABIN_SEATBELTS_ALERT_SWITCH_TOGGLE` [SDK-AMISCE] | `(A:CABIN SEATBELTS ALERT SWITCH, Bool)` [SDK-SYSV] | On/Off image |
| 2,3 | `NO SMOKE` | Dynamic Button | T2 | `K:CABIN_NO_SMOKING_ALERT_SWITCH_TOGGLE` [SDK-AMISCE] | `(A:CABIN NO SMOKING ALERT SWITCH, Bool)` [SDK-SYSV] | On/Off image |
| 2,4 | | Empty | | | | PAX SAFE: the passenger safety lights, no name until the Longitude's input event list |
| 2,5 | | Empty | | | | |
| 2,6 | | Empty | | | | |
| 2,7 | | Empty | | | | |
| 2,8 | | Empty | | | | |
| 3,1 | | Empty | | | | |
| 3,2 | `CABIN` | Dynamic Button | T2 | `K:TOGGLE_CABIN_LIGHTS` [SDK-ELECE] | `(A:LIGHT CABIN, Bool)` [SDK-SYSV] | On/Off image |
| 3,3 | `PANEL` | Dynamic Button | T2 | `K:PANEL_LIGHTS_TOGGLE` [SDK-ELECE] | `(A:LIGHT PANEL, Bool)` [SDK-SYSV] | On/Off image |
| 3,4 | | Empty | | | | |
| 3,5 | | Empty | | | | |
| 3,6 | | Empty | | | | |
| 3,7 | | Empty | | | | |
| 3,8 | | Empty | | | | |
| 4,1 | | Empty | | | | |
| 4,2 | | Empty | | | | |
| 4,3 | | Empty | | | | |
| 4,4 | | Empty | | | | |
| 4,5 | | Empty | | | | |
| 4,6 | | Empty | | | | |
| 4,7 | | Empty | | | | |
| 4,8 | | Empty | | | | |

## What the keys do

- **Main:** as on the CJ4 ([cj4.md](cj4.md), "What the keys do"), except GEAR: it shows the gear handle (`UP`
  or `DOWN`); a short press does nothing, a long press (half a second or more) sends the gear toggle event.
- **Trim:** the CJ4's trim keys and gauges; SPD BRK toggles the speed brake (a press) and shows the handle
  position in percent; SPLR ARM toggles the spoiler arming, lit while armed.
- **Views and outside:** the VisionJet's camera keys ("Views and outside views").
- **GTC:** each key turns or pushes one GTC knob once ("The GTC page").
- **Autopilot:** the CJ4's keys; A/T toggles the autothrottle arming, lit from the arm SimVar.
- **Systems:** BAT L, BAT R, GEN L, GEN R, APU GEN and EXT PWR toggle by the standard events, each lit from
  its SimVar; AVIONICS, BUS V, BATT A, HYD PSI, APU % and XFER are readouts; APU START and APU OFF send the
  APU starter and APU off events on a long press only, both lit while the APU switch is on; PUMP L and PUMP R
  toggle the fuel pumps, lit from the pump switch SimVar.
- **Engine:** the CJ4's readouts; AUTO START and AUTO STOP send the sim's auto start and auto shutdown events
  on a long press only, lit while engine 1 runs.
- **ICE/ENV and lights:** the CJ4's keys; LOGO toggles the logo light, lit from its SimVar.
- **Copied pages:** sim rate, V-speeds, COM pad and transponder work as on the CJ4.

## Which route each key uses

The rule of the other 2024 profiles: a cockpit switch takes the aircraft's input event first, because the
cockpit switches of the 2024 C172, VisionJet and 737 drive input events, sometimes with another index than the
standard event. The Longitude's input event list does not exist yet, so 36 switch keys use the standard
event with the SimVar as their read (the five long-press keys included), and a control with
no standard event is a readout or empty. An input event from the list replaces a standard event in a later
unit ("After the purchase").

| Keys | Event and read | Source |
|---|---|---|
| main 1,1 `BAT`, systems 1,2 `BAT L` and 1,3 `BAT R` | `K:TOGGLE_MASTER_BATTERY:1` and `:2`, `(A:ELECTRICAL MASTER BATTERY:1, Bool)` and `:2` | SDK-ELECE, SDK-ELECV |
| main 1,4 `PARK` | `K:PARKING_BRAKES`, `(A:BRAKE PARKING POSITION, Bool)` | AM; failed in the SF50; SDK-GEARV |
| main 1,5 `GEAR` (long press) | `K:GEAR_TOGGLE`, `(A:GEAR HANDLE POSITION, Bool)` | SDK-GSE, SDK-GEARV |
| main 4,1 `NAV LT`, 4,2 `BCN`, 4,3 `STRB`, 4,4 `LDG`, 4,5 `TAXI` | `K:TOGGLE_NAV_LIGHTS`, `K:TOGGLE_BEACON_LIGHTS`, `K:STROBES_TOGGLE`, `K:LANDING_LIGHTS_TOGGLE`, `K:TOGGLE_TAXI_LIGHTS`, each with its `LIGHT` SimVar | SDK-ELECE, SDK-SYSV |
| main 4,6 `PITOT` | `K:PITOT_HEAT_TOGGLE`, `(A:PITOT HEAT, Bool)` | SDK-AMISCE, SDK-SYSV |
| main 4,7 `ICE`, iceenv 1,4 `WING/STAB` | `K:TOGGLE_STRUCTURAL_DEICE`, `(A:STRUCTURAL DEICE SWITCH, Bool)` | SDK-AMISCE, SDK-SYSV |
| trim 1,6 `SPD BRK`, 1,7 `SPLR ARM` | `K:SPOILERS_TOGGLE`, `K:SPOILERS_ARM_TOGGLE`, `(A:SPOILERS HANDLE POSITION, percent)`, `(A:SPOILERS ARMED, Bool)` | SDK-FCE, SDK-CTLV |
| autopilot 4,7 `A/T` | `K:AUTO_THROTTLE_ARM`, `(A:AUTOPILOT THROTTLE ARM, Bool)` | SDK-APE, SDK-APV |
| systems 1,4 `GEN L`, 1,5 `GEN R` | `K:TOGGLE_ALTERNATOR1`, `K:TOGGLE_ALTERNATOR2`, `(A:GENERAL ENG MASTER ALTERNATOR:1, Bool)` and `:2` | SDK-ELECE, SDK-ENGV |
| systems 1,7 `APU GEN`, 1,8 `EXT PWR` | `K:APU_GENERATOR_SWITCH_TOGGLE:1`, `K:TOGGLE_EXTERNAL_POWER`, `(A:APU GENERATOR SWITCH:1, Bool)`, `(A:EXTERNAL POWER ON:1, Bool)` | SDK-ELECE, SDK-ELECV |
| systems 2,6 `APU START`, 2,7 `APU OFF` (long press) | `K:APU_STARTER`, `K:APU_OFF_SWITCH`, `(A:APU SWITCH, Bool)` | SDK-ELECE, SDK-ELECV |
| systems 3,3 `PUMP L`, 3,4 `PUMP R` | `K:TOGGLE_ELECT_FUEL_PUMP1`, `K:TOGGLE_ELECT_FUEL_PUMP2`, `(A:GENERAL ENG FUEL PUMP SWITCH:1, Bool)` and `:2` | SDK-ENGE, SDK-ENGV |
| engine 4,6 `AUTO START`, 4,7 `AUTO STOP` (long press) | `K:ENGINE_AUTO_START`, `K:ENGINE_AUTO_SHUTDOWN`, `(A:GENERAL ENG COMBUSTION:1, Bool)` | SDK-ENGE, SDK-ENGV |
| iceenv 1,2 `ENG AI L`, 1,3 `ENG AI R` | `K:ANTI_ICE_TOGGLE_ENG1`, `K:ANTI_ICE_TOGGLE_ENG2`, `(A:ENG ANTI ICE:1, Bool)` and `:2` | SDK-ENGE, SDK-ENGV |
| iceenv 1,5 `WSHLD` | `K:WINDSHIELD_DEICE_TOGGLE`, `(A:WINDSHIELD DEICE SWITCH, Bool)` | SDK-AMISCE, SDK-SYSV |
| lights 1,2 `RECOG`, 1,3 `WING`, 1,4 `LOGO`, 3,2 `CABIN`, 3,3 `PANEL` | `K:TOGGLE_RECOGNITION_LIGHTS`, `K:TOGGLE_WING_LIGHTS`, `K:TOGGLE_LOGO_LIGHTS`, `K:TOGGLE_CABIN_LIGHTS`, `K:PANEL_LIGHTS_TOGGLE`, each with its `LIGHT` SimVar | SDK-ELECE, SDK-SYSV |
| lights 2,2 `BELTS`, 2,3 `NO SMOKE` | `K:CABIN_SEATBELTS_ALERT_SWITCH_TOGGLE`, `K:CABIN_NO_SMOKING_ALERT_SWITCH_TOGGLE`, each with its SimVar | SDK-AMISCE, SDK-SYSV |

Everything else uses the routes of the CJ4 and VisionJet pages: standard events and SimVars, the camera and
transponder SimVar writes, and the shared scripts. The autopilot keys use the standard events too; the
Longitude's own buttons may be input events. Every index is the pilot's or the left side's (1), with 2 for
the right battery, engine, generator, pump and the second radios.

## Hold to repeat

The step keys repeat while held, by the route of the CJ4 profile ([cj4.md](cj4.md), "Hold to repeat"): this
profile's own script `Scripts/XL24-LONG.lua` is a copy of `XL24-CJ4.lua` with its own name, the same code,
speed profiles and limits and the same key table of 30 codes, one code per key. Neither script's hold test
has run in the sim yet. Each step key is a Simple Button with **Hold Switch** on and the command type Lua
Function: key down runs `lua:XL24-LONG:HOLD(n)`, key up `lua:XL24-LONG:RELEASE(n)` (README 2.1.2; PD-HOLD).
The behavior, the open points and the limits are those of [cj4.md](cj4.md), "Hold to repeat": a short press
sends one step; held, the key waits its delay and then steps faster; it stops at key up, at the step cap or
after about 20 s held; change pages only with no step key held. The GTC keys do not repeat in this first
build: one H-event per press.

| Codes | Keys | Event the script sends | Profile, cap |
|---|---|---|---|
| 1, 2 | autopilot 2,2 `HDG+`, 4,2 `HDG-` | `K:HEADING_BUG_INC`, `K:HEADING_BUG_DEC` (SDK-APE) | fast, 360 |
| 3, 4 | autopilot 2,3 `CRS+`, 4,3 `CRS-` | `K:VOR1_OBI_INC`, `K:VOR1_OBI_DEC` (SDK-RADE) | fast, 360 |
| 5, 6 | autopilot 2,4 `ALT+`, 4,4 `ALT-` | `K:AP_ALT_VAR_INC`, `K:AP_ALT_VAR_DEC` (SDK-APE) | alt, 400 |
| 7, 8 | autopilot 2,5 `VS+`, 4,5 `VS-` | `K:AP_VS_VAR_INC`, `K:AP_VS_VAR_DEC` (SDK-APE) | slow, 40 |
| 9, 10 | autopilot 2,6 `SPD+`, 4,6 `SPD-` | `K:AP_SPD_VAR_INC`, `K:AP_SPD_VAR_DEC` (SDK-APE) | fast, 200 |
| 11, 12 | radios 2,8 `BARO+`, 3,8 `BARO-` | `K:KOHLSMAN_INC`, `K:KOHLSMAN_DEC` (SDK-INSTE; weak, as visionjet-sf50.md) | baro, 200 |
| 13 to 18 | radios 2,2 to 2,7 (NAV1, NAV2, COM2 `MHZ+` / `KHZ+`) | `K:NAV1_RADIO_WHOLE_INC`, `K:NAV1_RADIO_FRACT_INC`, `K:NAV2_RADIO_WHOLE_INC`, `K:NAV2_RADIO_FRACT_INC`, `K:COM2_RADIO_WHOLE_INC`, `K:COM2_RADIO_FRACT_INC` (SDK-RADE) | MHZ slow, 30; KHZ fast, 200 |
| 19 to 24 | radios 3,2 to 3,7 (NAV1, NAV2, COM2 `MHZ-` / `KHZ-`) | the same six with `_DEC` (SDK-RADE) | MHZ slow, 30; KHZ fast, 200 |
| 25, 26 | trim 2,2 `TRIM UP`, 4,2 `TRIM DN` | `K:ELEV_TRIM_UP`, `K:ELEV_TRIM_DN` (SDK-FCE) | trim, 160 |
| 27, 28 | trim 2,6 `AIL L`, 2,8 `AIL R` | `K:AILERON_TRIM_LEFT`, `K:AILERON_TRIM_RIGHT` (SDK-FCE) | trim, 160 |
| 29, 30 | trim 3,6 `RUD L`, 3,8 `RUD R` | `K:RUDDER_TRIM_LEFT`, `K:RUDDER_TRIM_RIGHT` (SDK-FCE) | trim, 160 |

| Profile | Delay | Then (from the end of the delay) |
|---|---|---|
| fast | 400 ms | 10 steps/s to 1.5 s, 20/s to 3 s, then 60/s (3 per 50 ms) |
| alt | 400 ms | 10/s to 1.5 s, then 20/s |
| slow | 400 ms | 6.7/s (one per 150 ms) |
| baro | 400 ms | 10/s to 2 s, then 20/s |
| trim | 250 ms | 20/s, no speed-up (the cap of 160 steps comes at about 8 s) |

The cap counts the first step. Never repeated: the mode keys, FLAPS, BANK, the switches, the long-press keys,
the GTC keys, the sim rate keys and the pads.

## Guarded keys

**GEAR (main 1,5), APU START and APU OFF (systems 2,6 and 2,7), AUTO START and AUTO STOP (engine 4,6 and 4,7)
act on a long press only** (half a second or more, README 2.1): a short press sends nothing. The long press
sends the key's K-event once. This is the form of the 737's START and CUTOFF keys
([b737-max8.md](b737-max8.md), "Guarded keys"), with a K-event in place of an input event write.

- Whether PilotsDeck runs the long press command of a key whose short press command is none is a hand test,
  as on the 737 (no such key is tested yet). GEAR is a Display Value and the other four are Dynamic Buttons:
  record the result for both kinds.
- GEAR toggles: a long press moves the handle to the other position. Its readout shows `UP` or `DOWN` from the
  handle SimVar, so check it before the long press.
- APU START and APU OFF read the same APU switch SimVar, so both are lit while the APU switch is on. The SDK
  page says the APU events need the APU starter circuit (SDK-ELECE); the hand test shows whether the
  Longitude's APU starts from the event at all.
- AUTO START and AUTO STOP start and stop both engines with the sim's own auto start and auto shutdown; their
  light is engine 1's combustion only.
- Plain, as their cockpit controls: BAT L, BAT R, the generators, APU GEN, EXT PWR, the pumps, PARK, the light
  switches, A/T and the autopilot keys. BAT and the pumps are toggles: press them in flight only on purpose.

## The GTC page

The Longitude's G5000 type avionics are worked through touch controllers (GTC). The Working Title G3000 H
event list (WT-G3000H) names the vertical GTC's controls as `AS3000_TSC_Vertical_<index>_` plus the control:
`RightKnob_Large_INC` / `_DEC` (outer knob), `RightKnob_Small_INC` / `_DEC` (inner knob), `RightKnob_Push`,
`RightKnob_Push_Long`, `MiddleKnob_INC` / `_DEC` / `_Push` and `Joystick_INC` / `_DEC` / `_Push`. The keys
send these H-events (command type 8, as the C172's G1000 bezel keys,
[phase2-g1000-vspeeds.md](phase2-g1000-vspeeds.md)), one per press; H-events need the MobiFlight WASM module.

- **No lights:** an H-event can't be read (README 2.1.1), and no SimVar shows a GTC knob, so every GTC key has
  a fixed image and no light; the GTC screen shows the result.
- **The index:** the WT list says only "instrument index"; no source read names the pilot's GTC. The keys use
  GTC 1 (columns 2 to 4) and GTC 2 (columns 6 to 8). If the hand test shows no effect or the wrong GTC, the
  fallback is the indexes 2 and 3 ("Fallbacks").
- **Titles:** each title carries the GTC number (`GTC1 OUT-`, `GTC2 OUT-`), so the two columns can't be mixed
  up. OUT and IN are the right knob's outer and inner ring, PUSH and LONG its push and long push, MID the
  middle knob, RNG and JOY PUSH the joystick (its turn as the map range is a working value; what it does and
  which way is a test item).
- **Not here:** the joystick's pan (up, down, left, right) and the horizontal GTC family; later.

## Views and outside views

The views and outside pages are the VisionJet's VIEWS-1 pages and call the same shared script
`XL24-VIEWS.lua`, unchanged ([visionjet-sf50.md](visionjet-sf50.md), "Views and outside views (VIEWS-1)"):
`VIEW(t, n)` switches to a cockpit view, `OUT(s, t, n)` to an outside view and `CHASE(3)` to the chase camera,
and each key is lit by `IS(s, t, n)` only while the camera state, view type and option match its view
(SDK-CAMV). The script's flash on cockpit keys, its one-switch-at-a-time guard and its handling of other
camera states are as that section describes.

- **Indexes are working values.** The VisionJet's indexes came from a capture and a naming pass in the
  VisionJet. For the Longitude no capture exists: the pilot view keys use the options 0 to 4 and the
  instrument view keys 0 to 8, and the outside page keeps the VisionJet's values. A key whose view the
  Longitude lacks does nothing and stays dark; the hand test records it.
- **Titles are generic** (`PILOT 1` to `PILOT 5`, `INSTR 1` to `INSTR 9`) until a naming pass in the
  Longitude, as the VisionJet's; the outside page keeps the VisionJet's titles until then.

## What each key holds

The key kinds of [cj4.md](cj4.md), "What each key holds": every key is a copy of a real saved key with only
the listed fields changed (the generator does this).

| Kind | Action, copied from | Keys here |
|---|---|---|
| T2 K-event with SimVar read | Dynamic Button, the Phase 1 AP key (`p1:3,0`): Command Address a `K:` event, Value Address a SimVar; PARK copies the Phase 1 PARK key (`p1:1,0`); `1X` runs a Lua Function | the mode keys and switches on main, autopilot, trim, systems, iceenv and lights; xpdr 3,2; radios 4,6, 4,7; simrate 1,2 |
| T2 (template) | the Phase 1 AP key (`p1:3,0`) as it is | main 2,1 |
| T3 Display Value | the Phase 1 readout key (`p1:2,0`): Value Address, Format or Mappings; command none, or a press (and long press) command | every readout |
| T4 COM Radio | `com_radio` (templates.json) | main 3,1; compad 1,2; radios 1,2, 1,4, 1,6 |
| T5 Simple Button | `simple_button` with the AP key's states: a `K:` event, a fixed image, no read | main 3,3, 3,4; views 1,7; simrate 1,3, 1,5; xpdr 3,3 |
| T6 camera and transponder write | `avar_dynamic_button` (templates.json): writes and reads the same SimVar | views 1,2, 1,3; xpdr 2,2 to 2,4 |
| T6L view key | `avar_dynamic_button` with the command type Lua Function (14): Command `lua:XL24-VIEWS:...`, Value Address `lua:XL24-VIEWS:IS(...)` ([visionjet-sf50.md](visionjet-sf50.md), "What each key holds") | views rows 2 to 4; outside 1,3 and rows 2 to 4 |
| T7 H-event Simple Button | `simple_button` with the AP key's states: command type 8, an `H:` event, a fixed image, no read (the C172's G1000 bezel keys, [phase2-g1000-vspeeds.md](phase2-g1000-vspeeds.md)) | gtc: all 24 keys |
| T8 pad key | Simple Button with the command type Lua Function, a fixed image, no read ([phase2-com1-pad.md](phase2-com1-pad.md), "What each key holds") | xpdr: the digits, CLR and ENT |
| T8L lit pad key | Dynamic Button, the Phase 1 AP key (`p1:3,0`): command type Lua Function (14), Value Address `X:XL24_COMPAD_LIT_<key>`, Image Mapping on, title alignment middle ([visionjet-sf50.md](visionjet-sf50.md), "What each key holds") | compad: the digits, CLR and ENT |
| T9 Display Gauge | `display_gauge` (templates.json) | trim 2,7 and 3,7 (horizontal), 3,4 (vertical), each with a center line |
| GL long press only | as T2 (systems, engine) or T3 (main GEAR), with no command on a short press (command type 3, empty address) and the `K:` event as the long press command (README 2.1) | main 1,5; systems 2,6, 2,7; engine 4,6, 4,7 |
| H1 hold to repeat | as T5, with the command type Lua Function (14), Command `lua:XL24-LONG:HOLD(n)`, alternate command (`AddressActionOff`) `lua:XL24-LONG:RELEASE(n)`, Hold Switch on and no long press (README 2.1.1, 2.1.2) | autopilot 2,2 to 2,6, 4,2 to 4,6; radios 2,2 to 2,8, 3,2 to 3,8; trim 2,2, 2,6, 2,8, 3,6, 3,8, 4,2 |

"Folder" and "Back" are the Stream Deck app's own keys. Title sizes follow [navigation.md](navigation.md),
"Rules"; titles of 8 or more characters get a smaller size, as on the other profiles.

## Profile Manager mapping

A package can't carry an aircraft mapping ([package.md](package.md)), and the Longitude has **no search
string yet**: PilotsDeck logs the aircraft's string at the first Longitude flight. Until then pick
`MSFS2024 Longitude` on the Stream Deck by hand. Once the string is known:

1. Open the Profile Manager, **Profile Mapping**, and pick `MSFS2024 Longitude`.
2. Check "StreamDeck Profile modified for Switching".
3. Type a part of the logged aircraft string that only the Longitude has, press **Plus**, then **Save**.

A lead only, not confirmed: the sim's Longitude livery packages have `longitude` in their names
([longitude-research.md](longitude-research.md), "Search string"), so the aircraft string may hold
`longitude`.

## Keys without a light or on a fallback

So that the hand test can check each one:

- **No light, by design:** the 24 GTC keys (H-events can't be read); ATC, MAP and the sim rate keys (a sim
  window or the rate has no on/off state); the step keys (the readouts beside them show the result); the pad
  keys of xpdr.
- **Readouts in place of a key:** AVIONICS (no 2024 avionics master toggle on the SDK's electrical events
  page), XFER, the engine start, run and ignition readouts, GEAR (its short press).
- **Standard events in place of the Longitude's input events:** the 36 keys of "Which route each key
  uses".
- **Lights that may not follow:** A/T reads the autothrottle arm SimVar, which did not follow the VisionJet's
  autothrottle on the ground ([visionjet-sf50.md](visionjet-sf50.md)); GEN L and GEN R read the alternator
  SimVars, and the SDK lists the alternator events for its legacy electrical system only (SDK-ELECE); APU
  START and APU OFF light alike; AUTO START and AUTO STOP show engine 1 only.
- **Working values:** the battery indexes 1 and 2, the GTC indexes 1 and 2, the view indexes and titles, the
  APU % format (the SimVar's unit is a percent over 100: check that the key shows 0 to 100).

## What the keys show when the Longitude isn't there

- No sim, or no flight: PilotsDeck's own idle and waiting images, as on the other profiles.
- Another aircraft: the readouts and lit keys read standard SimVars (the two ENTRY readouts and the COM pad's
  twelve keys read internal variables), so they show that aircraft's own values.
- **Keys act on any aircraft that has their event:** the switches, FLAPS, PARK, GEAR, the APU and auto start
  keys, the autopilot, radio, trim and transponder keys send standard events and SimVar writes and move the
  loaded aircraft's own controls where it has them; the GTC keys act on any G3000 type GTC. Do not press them
  in another aircraft. The step keys act the same way and repeat while held (the script does not check the
  aircraft).
- The views, sim rate, ATC and MAP keys act on the sim itself, in any aircraft.
- If the Longitude ignores a standard event, the key's read stays where it was and the key's image does not
  change: the hand test records it.

## Not on these pages, and why

**Later, once the input event list is known** (no SDK or Working Title name for them, or one that was not
chosen; their positions are empty or not laid out yet):

- autopilot 1,8 VNAV: no 2024 VNAV event was found (SDK-APE);
- autopilot 4,8 AP DISC: no sourced event was chosen;
- the stabilizer anti-ice as a key of its own, and the left and right pitot heat (iceenv 1,6 P/S L and 1,7
  P/S R; main 4,6 PITOT sends the SDK's pitot heat, which has no side);
- the bus tie, standby power and the left and right bus keys;
- the passenger safety lights (lights 2,4) and the pulse light; the second landing light;
- the master warning and master caution buttons;
- the engine run and start buttons per side (the engine page shows their state as readouts);
- the GTC joystick's pan, the other GTC family, and the camera view titles (the naming pass).

**Kept empty:** MORE 1,3 and 2,6 to 2,8 (later pages), checklist 1,2 (a checklist key), iceenv 3,2 (as on the
CJ4's page; no sourced name for the Longitude). The copied empty positions stay as on their pages: vspeeds 1,5
and 2,3 (Vx and Vno have no SimVar), xpdr 1,7 and 1,8 (codes use the digits 0 to 7), views 2,6 to 2,8 and 4,2
to 4,8, outside 1,2, 1,7 and 1,8, main 1,3 (the pump keys are on SYSTEMS).

**Never on these pages:** keyboard bindings and anything tied to a controller or a device (TrackIR on/off
included), fuel transfer writes, TOGA, the copilot's side.

## The AeroLens feature list

A paid camera profile for the Longitude, AeroLens Pro Enhanced (AEROLENS), was set as the feature target of
the views pages. Its product page names camera features only (no systems, autopilot or lights), so the match
is our views and outside pages. Our pages come from the repo's own VIEWS-1 design, not from that product: no
text, image, title or layout of it is used.

| Group | Feature (in our words) | Our layout | How | Verdict |
|---|---|---|---|---|
| Cameras | 5 cockpit cameras | views 2,1 to 2,5 | `lua:XL24-VIEWS:VIEW(1,n)`, n 0 to 4, light `IS(2,1,n)` (SDK-CAMV) | better: each key is lit while its view is on; titles after the naming pass |
| Cameras | 8 quick views | outside 2,1 to 2,8 | `lua:XL24-VIEWS:OUT(...)`, the VisionJet's external quick view keys | match (lit) |
| Cameras | 9 instrument cameras | views 3,1 to 3,8 and 4,1 | `lua:XL24-VIEWS:VIEW(2,n)`, n 0 to 8 | match; better: lit; titles after the naming pass |
| Cameras | 4 showcase cameras | outside 1,3 CHASE and rows 3 and 4 (16 environment cameras) | the VisionJet's outside keys | better: 17 against 4 |
| Cameras | 11 own enhanced views | none | they are custom camera definitions, not camera states a SimVar sets | not possible with MSFS 2024 variables: no SimVar or event sets a free camera pose |
| Cameras | 10 save and 10 load custom cameras | none | no sourced event; the sim's custom camera save and load are keyboard bindings | later: needs an SDK source (no keyboard bindings by the repo's rule) |
| Other | colour-coded keys | every page | lit keys read the sim's state (T2, T6L) | better: the colour follows the sim, not the press |
| Other | cockpit and drone zoom | none | `K:ZOOM_PLUS` and `K:ZOOM_MINUS` exist ([aircraft-mappings.md](aircraft-mappings.md), the C172's views rows) but were left out untested | later |
| Other | time of day +/- | none | no sourced event found | later: needs a source |
| Other | home and profile switcher | the back keys and folders; PilotsDeck's automatic switching | Stream Deck folders; the search string after the first flight | match |
| Other | TrackIR on/off | none | device-specific | not possible by the repo's rule (nothing tied to a controller or device) |
| Other | drone control panel | outside 1,4 CAMERA shows `DRONE` (state 8) | readout only | later: drone moves need a source |
| Other | readouts of the camera state | views and outside 1,4 to 1,6 | `CAMERA STATE`, `CAMERA VIEW TYPE AND INDEX` (SDK-CAMV) | better: not on the product page |

What this profile has that the product page does not name: the whole cockpit (autopilot with lights and
targets, A/T, the GTC knobs, radios, the COM and transponder pads, baro, lights, electrical with the APU, fuel
pumps, engines with a guarded auto start, anti-ice, pressurization readouts, trim with gauges, speed brake and
spoilers, gear, V-speeds, sim rate).

## How to test

Run [tests/manual-checklist.md](../tests/manual-checklist.md), section "Citation Longitude profile (LONG-1)",
once the Longitude is in the aircraft list. The first flight (the input event list and the aircraft string)
comes first. Test the pages in this order: main, autopilot, gtc, systems, engine, then the others. As on the
other profiles, check both directions: press a key and watch the cockpit, then **work the control in the
cockpit with the mouse and check that the key follows without a key being pressed.** Never press GEAR, APU
START, APU OFF, AUTO START or AUTO STOP expecting an action on a short press. Hold each step key for 1, 3 and
10 s and check that the repeat stops at once on release and never runs on. Record which keys do nothing
(their input event is the fix), the GTC index that moves the pilot's GTC, every view a key does not show, and
every unit or format that does not match the cockpit.

## After the purchase

None of this blocks the first build; it follows once the Longitude is bought and in the aircraft list.

1. **First flight:** with the Stream Deck app and PilotsDeck running, load a Longitude flight, wait about 30
   s, quit to the menu. PilotsDeck writes the aircraft's input event list (copied to `docs/reference/`), and
   its log gives the aircraft string for the search string.
2. **Captures and a naming pass:** the repo's read-only SimConnect monitor records which variable each cockpit
   control drives while you work the controls with the mouse, group by group (batteries, generators and APU,
   external power, lights, anti-ice, fuel pumps, engine start, the autopilot modes and knobs, gear and
   spoilers, the GTC knobs), and you name what each views and outside key shows.
3. **A repair unit:** where the list and the captures show that the cockpit ignores a standard event, the key
   moves to the Longitude's input event (the standard event as its fallback) and its read to the variable
   the capture shows; the later keys get their names; the search string is set; the mapping rows get their
   dates.

## Fallbacks

Use one only if the checklist shows the main route does not work, and say which one you used. None is
tested. A key that fails with no working fallback becomes a readout (command none) or Empty, and its row in
aircraft-mappings.md says "does not work".

| Key | If it fails | Fallback | Source |
|---|---|---|---|
| The 36 switch keys of "Which route each key uses" | The event does nothing, or the key does not follow the cockpit switch | The control's input event once the list is known; until then a readout of the key's read (command none) | [longitude-research.md](longitude-research.md) |
| BAT L, BAT R | A key moves the other battery or none | The indexes swapped, or a readout | SDK-ELECE, SDK-ELECV |
| GEN L, GEN R | The alternator events (legacy electrical system only) do nothing | Readouts of the alternator SimVars | SDK-ELECE |
| GTC keys | No effect, or the wrong GTC moves | The indexes 2 and 3 in place of 1 and 2; else the page waits for the input event list | WT-G3000H |
| GEAR, APU START, APU OFF, AUTO START, AUTO STOP | The long press does nothing, or a long press is not wanted | Readouts (command none) | README 2.1 |
| A/T | The press does not arm the autothrottle, or the light does not follow | A readout, then the Longitude's input event once the list is known | SDK-APE, SDK-APV; [visionjet-sf50.md](visionjet-sf50.md) |
| View keys | A key shows another view or none | Its option from the naming pass; else Empty | SDK-CAMV |
| Hold to repeat | The keys do not repeat, or a repeat runs on after release | The CJ4's fallbacks ([cj4.md](cj4.md), "Fallbacks") | PD-HOLD |
| PARK, CRS+/-, SPD+/-, BARO, BARO+/-, XFER, IGN, FLAPS, the readouts' units, COCKPIT, EXTERNAL, the xpdr writes, the COM pad | As on the CJ4 | The CJ4's fallbacks for the same keys ([cj4.md](cj4.md), "Fallbacks") | [cj4.md](cj4.md) |
| APU % | The number is 0 to 1, not 0 to 100 | Another format or unit after the test | SDK-ELECV, SDK-UNITS |

## When it passes

1. Any change found in the test goes into `tools/profilegen/longitude.json` and this doc; then the profile is
   regenerated (not exported from the app) and imported again.
2. Fill in the "Verified" column of the rows in aircraft-mappings.md ("Cessna Citation Longitude (MSFS 2024
   default, LONG-1)") with the date and sim version, for each function that passed; mark a row "does not work"
   where a key failed.

## Sources

Bracket words that are remarks, not sources: "failed in the SF50", "weak", "as visionjet-sf50.md" and
"written by the script".

| Tag | Source |
|---|---|
| SDK-APE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-autopilot-and-flight-assistance-events/, read 2026-11-18; `AUTO_THROTTLE_ARM` ("Toggles autothrottle arming mode") as in [visionjet-sf50.md](visionjet-sf50.md), "Sources", read 2026-11-16 |
| SDK-APV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-autopilot-and-assistant-variables/, read 2026-11-18; `AUTOPILOT THROTTLE ARM` as in [visionjet-sf50.md](visionjet-sf50.md), "Sources", read 2026-11-16 |
| SDK-ELECE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-electrical-events/, read 2026-11-18; read again 2026-12-01 for the Longitude ([longitude-research.md](longitude-research.md), "Sources") |
| SDK-ELECV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-electrics-variables/ (as in [visionjet-g2-research.md](visionjet-g2-research.md)); read again 2026-12-01 for the Longitude ([longitude-research.md](longitude-research.md), "Sources") |
| SDK-AMISCE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-miscellaneous-events/, read 2026-11-18 |
| SDK-ENGE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-engine-events/, read 2026-11-18; read again 2026-12-01 for the Longitude ([longitude-research.md](longitude-research.md), "Sources") |
| SDK-ENGV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-engine-variables/, read 2026-11-18; read again 2026-12-01 for the Longitude ([longitude-research.md](longitude-research.md), "Sources") |
| SDK-FUELV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-fuel-variables/, read 2026-11-18 |
| SDK-SYSV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-system-variables/, read 2026-11-18; read again 2026-12-01 for the Longitude ([longitude-research.md](longitude-research.md), "Sources") |
| SDK-FCE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-flight-control-events/, read 2026-11-18; read again 2026-12-01 for the Longitude ([longitude-research.md](longitude-research.md), "Sources") |
| SDK-CTLV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-control-variables/, read 2026-11-18 |
| SDK-GEARV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-brake-and-landing-gear-variables/ (as in [visionjet-g2-research.md](visionjet-g2-research.md)) |
| SDK-FMV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-flight-model-variables/ (as in [phase2-g1000-vspeeds.md](phase2-g1000-vspeeds.md)) |
| SDK-RADE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-radio-navigation-events/ (as in [phase2-main-page.md](phase2-main-page.md)) |
| SDK-RADV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/aircraft-simvars/aircraft-radio-navigation-variables/ (as in [phase2-main-page.md](phase2-main-page.md)) |
| SDK-INSTE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-instrumentation-events/ (as in [phase2-main-page.md](phase2-main-page.md)) |
| SDK-MISCE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/miscellaneous-events/ (as in [phase2-main-page.md](phase2-main-page.md)) |
| SDK-CAMV | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/camera-variables/ (as in [phase2-trim-views.md](phase2-trim-views.md)) |
| SDK-UNITS | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/simvars/simulation-variable-units/ (as in [phase2-main-page.md](phase2-main-page.md)) |
| SDK-ENVV, SDK20-CTLV | The SDK pages named in [phase2-sim-rate.md](phase2-sim-rate.md) (SDK-ENVV) and [phase2-trim-views.md](phase2-trim-views.md) (SDK20-CTLV), "Sources" |
| README | PilotsDeck README, https://github.com/Fragtality/PilotsDeck/blob/master/README.md (read 2026-11-16): 2.1 (Second command on a long press, >= 500 ms), 2.1.1 (A-Var `(A:Name:Index, Unit)`, B-Var "The Name of the B-Var with preceding `B:`!", K-Var, L-Var with On and Off values, H-Var "can't be read"), 2.1.2, 3.5.1 |
| INTERNAL, LUAFUNC (after README 2.1.1) | The internal variable (`X:`) and Lua Function (`lua:`) address kinds of README 2.1.1, as [phase2-com1-pad.md](phase2-com1-pad.md) and [visionjet-sf50.md](visionjet-sf50.md), "Sources" |
| PD-HOLD | PilotsDeck README at commit 11bdf1f (https://raw.githubusercontent.com/Fragtality/PilotsDeck/11bdf1f/README.md), read 2026-11-17 (V-3): 2.1 (a Second Command when pressed 500 ms or longer, sent once), 2.1.2 (Hold Switch: the normal command on key down, the alternate command on key up; with Hold Switch no long press command), 3.5 (standard scripts in `Scripts`, their state kept while loaded), 3.5.1 (`SimCommand`, `Sleep`, `Log`), 3.5.2 (global scripts, `RunInterval`), 4.1 (`TickDelay` only between encoder ticks); and its source at 11bdf1f7daf4828f822c18919952fe5b66153e58: `Plugin/Actions/Simple/ActionBaseSimple.cs` 534 to 536, 549, 563 to 566 (a holdable command at key down, its key-up form at key up, nothing repeats), `Plugin/Simulator/SimCommand.cs` 77 to 82, 94 to 97 (a Lua Function is holdable), `Plugin/Simulator/ConnectorNone.cs` 45 to 48 (each Lua call on its own task), `Plugin/Resources/Scripts/ManagedScript.cs` 359 (`SimCommand` queues the event), 406 (`Sleep` is `Thread.Sleep`); V-UX, read 2026-11-23 at the same commit: `Plugin/Actions/ActionManager.cs` `OnKeyUp` (a key up goes to the key whose context the app names; a key no longer registered is not found), `Plugin/Actions/Simple/ActionBaseSimple.cs` `OnKeyUp` (runs the key-up command without a check that the key down came first) |
| PD-SRC, P2-6 route ruling | As [phase2-sim-rate.md](phase2-sim-rate.md) and [phase2-com1-pad.md](phase2-com1-pad.md), "Sources" ("PD-SRC string A-Var": as [phase3-radios.md](phase3-radios.md), "Sources") |
| AM | [aircraft-mappings.md](aircraft-mappings.md): verified on the 2024 C172 (2026-11-11), not on the Longitude |
| HH-MS | HubHop presets for "Cirrus SF50 Vision Jet (MSFS2024)" (vendor Microsoft), https://hubhop.mobiflight.com/presets/?aircraft=Cirrus+SF50+Vision+Jet+%28MSFS2024%29, read 2026-11-16, as in [visionjet-sf50.md](visionjet-sf50.md), "Sources": a source for the VisionJet, not for the Longitude (the preset "SF50 Baro PUSH STD" sends `K:BAROMETRIC_STD_PRESSURE` and then writes an input event of the SF50, so it does not show that the event alone is enough, [visionjet-g2-research.md](visionjet-g2-research.md)) |
| SDK-GSE | https://docs.flightsimulator.com/msfs2024/retail/programming-apis/key-events/aircraft-general-systems-events/ (`GEAR_TOGGLE`, `PARKING_BRAKES`), read 2026-12-01 ([longitude-research.md](longitude-research.md), "Sources") |
| README-LUA | PilotsDeck README at master, https://raw.githubusercontent.com/Fragtality/PilotsDeck/master/README.md, read 2026-11-28 (VIEWS-1): 2.1.1 (the Lua Function command `lua:<file>:<function>(<arguments>)`, LUAFUNC: the file name is not case-sensitive, the function name is; the plugin ignores a command's return value), 3.5 (a standard script's functions as a key's value are run every process cycle, 50 ms; its state is kept while it is loaded; a changed file reloads it), 3.5.1 (`SimVar` registers a read, `SimRead` reads, `SimWrite` writes, `Sleep` waits, `Log` writes to `lua.log`) |
| WT-G3000H | MSFS Avionics Framework docs (2024), G3000 H event list, https://microsoft.github.io/msfs-avionics-mirror/2024/docs/avionics/g3000/h-event-list, read 2026-12-01 ([longitude-research.md](longitude-research.md), "Sources"): the vertical GTC's `AS3000_TSC_Vertical_<index>_` events (outer and inner right knob, its push and long push, the middle knob, the joystick); the GTC index is the instrument index |
| WT-G3K-OV | MSFS Avionics Framework docs (2024), G3000 overview, https://microsoft.github.io/msfs-avionics-mirror/2024/docs/avionics/g3000/overview, read 2026-12-01 ([longitude-research.md](longitude-research.md), "Sources"): the package reproduces the Garmin G3000 and G5000 |
| AEROLENS | flightsim.to store, AeroLens Pro Enhanced Longitude profile (Flight Panels), https://flightsim.to/store/product/aerolens-pro-enhanced-asobo-cessna-citation-longitude-stream-deck-profile, read 2026-12-01 ([longitude-research.md](longitude-research.md), "Public Stream Deck setups"): the feature list only |
