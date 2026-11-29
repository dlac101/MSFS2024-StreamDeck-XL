-- XL24-VIEWS.lua: camera view keys for the VisionJet profile (PilotsDeck standard script).
-- Pages and keys: docs/visionjet-sf50.md, "Views and outside views". Not yet sim-tested.
--
-- Each view key is a Dynamic Button with command type Lua Function. Its command switches the camera and its
-- light reads it back:
--   VIEW(t, n)    a cockpit view: view type t (1 pilot, 2 instrument), option n ("lua:XL24-VIEWS:VIEW(1,4)")
--   OUT(s, t, n)  an outside view: camera state s with view type t (3 with 4: an external quick view,
--                 5 with 5: an environment camera), option n ("lua:XL24-VIEWS:OUT(3,4,0)")
--   CHASE(s)      the plain chase camera, state 3 only ("lua:XL24-VIEWS:CHASE(3)")
--   IS(s, t, n)   the light: 1 when the camera state, view type and option are s, t and n, else 0
--                 ("lua:XL24-VIEWS:IS(2,1,4)"); it only reads, so it also lights a view set another way
-- (PilotsDeck README 2.1.1 Lua Function addresses, 3.5.1 SimVar, SimRead, SimWrite, Sleep and Log.)
--
-- The steps and why: a cockpit key first writes the chase state, waits OUT_MS, writes the cockpit state and
-- waits BACK_MS, then writes the type, waits TYPE_MS and writes the option. The sim undoes an option change
-- within the same view type and does not keep two type writes in a row, but leaving the chase camera resets
-- the type, so after the detour the type write is always a change and the option holds. The cost is a short
-- look at the outside view on every cockpit key. An outside key writes its state, waits OUT_MS, then the
-- type, waits TYPE_MS and writes the option, with no detour. CHASE goes to the cockpit first when the camera
-- is not there and waits OUT_MS, then writes state 3: a cockpit to chase write gives the plain chase camera.
-- These waits are the ones that held in the write tests; shorter or longer ones are untested.
--
-- One switch at a time: the camera is one shared state, and two switches that run at once mix their
-- writes, so one flag covers VIEW, OUT and CHASE. A press while a switch runs is ignored and logged. The
-- flag is reset after every switch, also after an error (pcall).
-- The script writes only when the camera is in the cockpit, chase, fixed or environment state (2 to 5). In
-- any other state (no flight loaded, a menu, the drone or a showcase camera) it writes nothing and logs it.
-- A command with values no key uses writes nothing and is logged.
-- The script writes only the three camera SimVars below, sends no event and does not check which aircraft is
-- loaded (its keys are only in the VisionJet profile).

local STATE = "(A:CAMERA STATE, Enum)"
local TYPE  = "(A:CAMERA VIEW TYPE AND INDEX:0, Enum)"
local NUM   = "(A:CAMERA VIEW TYPE AND INDEX:1, number)"
SimVar(STATE)
SimVar(TYPE)
SimVar(NUM)

local OUT_MS  = 500   -- after the state write (the chase state of a cockpit switch, or an outside state)
local BACK_MS = 300   -- after the cockpit state write of a cockpit switch
local TYPE_MS = 100   -- between the type and the option

local busy = false    -- a switch is running (one flag for every switching key)

-- a whole number 0 or more
local function whole(n)
    return n ~= nil and n >= 0 and n == math.floor(n)
end

-- true when the camera is in a state the keys switch from; else logs it
local function state_ok()
    local s = tonumber(SimRead(STATE))
    if s == 2 or s == 3 or s == 4 or s == 5 then
        return true
    end
    Log("XL24-VIEWS: camera state " .. tostring(s) .. ", nothing written")
    return false
end

local function cockpit_steps(t, n)
    SimWrite(STATE, 3)
    Sleep(OUT_MS)
    SimWrite(STATE, 2)
    Sleep(BACK_MS)
    SimWrite(TYPE, t)
    Sleep(TYPE_MS)
    SimWrite(NUM, n)
end

local function outside_steps(s, t, n)
    SimWrite(STATE, s)
    Sleep(OUT_MS)
    SimWrite(TYPE, t)
    Sleep(TYPE_MS)
    SimWrite(NUM, n)
end

local function chase_steps(s)
    if tonumber(SimRead(STATE)) ~= 2 then
        SimWrite(STATE, 2)
        Sleep(OUT_MS)
    end
    SimWrite(STATE, s)
end

-- runs one switch: ignored while another runs, nothing written in a state no key expects
local function switch(steps, a, b, c)
    if busy then
        Log("XL24-VIEWS: press ignored, a view switch is still running")
        return
    end
    if not state_ok() then
        return
    end
    busy = true
    local ok, err = pcall(steps, a, b, c)
    busy = false
    if not ok then Log("XL24-VIEWS: error: " .. tostring(err)) end
end

-- a cockpit view: pilot (t = 1) or instrument (t = 2) view type, option n
function VIEW(t, n)
    t, n = tonumber(t), tonumber(n)
    if (t ~= 1 and t ~= 2) or not whole(n) then
        Log("XL24-VIEWS: VIEW(" .. tostring(t) .. ", " .. tostring(n) .. ") is no view, nothing written")
        return
    end
    switch(cockpit_steps, t, n)
end

-- an outside view: external quick view (s = 3, t = 4) or environment camera (s = 5, t = 5), option n
function OUT(s, t, n)
    s, t, n = tonumber(s), tonumber(t), tonumber(n)
    if not ((s == 3 and t == 4) or (s == 5 and t == 5)) or not whole(n) then
        Log("XL24-VIEWS: OUT(" .. tostring(s) .. ", " .. tostring(t) .. ", " .. tostring(n) ..
            ") is no view, nothing written")
        return
    end
    switch(outside_steps, s, t, n)
end

-- the plain chase camera (s = 3), by way of the cockpit
function CHASE(s)
    s = tonumber(s)
    if s ~= 3 then
        Log("XL24-VIEWS: CHASE(" .. tostring(s) .. ") is no view, nothing written")
        return
    end
    switch(chase_steps, s)
end

-- the light: 1 when the camera shows state s, view type t and option n, else 0 (no write)
function IS(s, t, n)
    if tonumber(SimRead(STATE)) == tonumber(s) and tonumber(SimRead(TYPE)) == tonumber(t)
        and tonumber(SimRead(NUM)) == tonumber(n) then
        return 1
    end
    return 0
end
