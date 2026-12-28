-- Stub test for panther_devtool.lua: all 17 functions, fallback paths, logging.
-- Run from a writable directory with a `logs` folder:
--   lua5.4 projects/Anno-Forge/Devtool_Keys/tests/stub_test.lua

local calls = {}
local function rec(name, ...)
    local args = {...}
    local parts = {}
    for _, a in ipairs(args) do parts[#parts + 1] = tostring(a) end
    calls[#calls + 1] = name .. "(" .. table.concat(parts, ",") .. ")"
end
local function last_call() return calls[#calls] end
local function clear_calls() calls = {} end

local cheat = {
    ignoreBuildingCosts = false,
    superShipSpeed = false,
    ignoreFertilities = false,
    productivity = false,
    electricity = false,
    upgradeCheck = false,
}

local function make_area(tag)
    return {
        Economy = {
            AddAmount = function(...) rec(tag .. ".AddAmount", ...) end,
        },
    }
end

ts = {
    AreaManager = {
        AreaPopulation = {
            SetFillAllResidencesOnIsland = function() rec("FillHouses") end,
        },
    },
    Cheat = {
        GlobalCheats = {
            ToggleIgnoreBuildingCosts = function()
                cheat.ignoreBuildingCosts = not cheat.ignoreBuildingCosts
                rec("ToggleIgnoreBuildingCosts")
            end,
            GetIgnoreBuildingCosts = function() return cheat.ignoreBuildingCosts end,
            ToggleSuperShipSpeed = function()
                cheat.superShipSpeed = not cheat.superShipSpeed
                rec("ToggleSuperShipSpeed")
            end,
            GetSuperShipSpeedEnabled = function() return cheat.superShipSpeed end,
            ToggleIgnoreFertilities = function()
                cheat.ignoreFertilities = not cheat.ignoreFertilities
                rec("ToggleIgnoreFertilities")
            end,
            GetIgnoreFertilities = function() return cheat.ignoreFertilities end,
            ToggleProductivity = function()
                cheat.productivity = not cheat.productivity
                rec("ToggleProductivity")
            end,
            GetIsProductivityCheated = function() return cheat.productivity end,
            ToggleElectricity = function()
                cheat.electricity = not cheat.electricity
                rec("ToggleElectricity")
            end,
            GetIsElectricityCheated = function() return cheat.electricity end,
            ToggleUpgradeCheck = function()
                cheat.upgradeCheck = not cheat.upgradeCheck
                rec("ToggleUpgradeCheck")
            end,
        },
    },
    Area = { Current = nil, CurrentSelectedArea = nil },
    Economy = {
        MetaStorage = {
            AddAmount = function(a, b) rec("MetaStorage.AddAmount", a, b) end,
        },
    },
    Selection = {
        Object = {
            Shipyard = { SetCheatSkipRemainingTime = function() rec("SkipShip") end },
            Monument = { SetCheatUpgradeMicro = function() rec("SkipMonument") end },
        },
    },
    Research = { SetSkipCraftingTimeCheat = function() rec("FinishResearch") end },
    Discovery = { ShowAll = function() rec("ShowAll") end },
}
session = { getSessionGUID = function() return 180023 end }
game = {
    startBuild = function(g) rec("startBuild", g) end,
    fastQuit = function() rec("fastQuit") end,
}

local script_path = arg[1] or "/mnt/F/Anno-Modding/Projects/Anno-Forge/Devtool_Keys/data/scripts/panther_devtool.lua"
dofile(script_path)
assert(PantherDevtool ~= nil, "PantherDevtool table missing")

local log_path = "logs/panther_devtool_log.txt"
local function read_log()
    local f = assert(io.open(log_path, "r"))
    local s = f:read("*a") or ""
    f:close()
    return s
end
local function last_log_line()
    local last = nil
    for line in read_log():gmatch("[^\n]+") do last = line end
    return last or ""
end
local function log_line_count()
    local n = 0
    for _ in read_log():gmatch("[^\n]+") do n = n + 1 end
    return n
end
local function expect(cond, msg)
    if not cond then error("FAIL: " .. msg, 2) end
    print("ok  " .. msg)
end

-- FillStorage: current island, fixed 5000, one argument, no capacity check
ts.Area.Current = make_area("Current")
clear_calls()
PantherDevtool.FillStorage()
expect(last_call() == "Current.AddAmount(5000)", "FillStorage Current.AddAmount(5000) one arg")
expect(#calls == 1, "FillStorage made exactly one call (no GetStorageCapacity)")

-- FillHouses
clear_calls()
PantherDevtool.FillHouses()
expect(last_call() == "FillHouses()", "FillHouses call")
expect(last_log_line():find("| FillHouses | session=180023 | ok", 1, true) ~= nil, "FillHouses log line")

-- ToggleFreeBuild logs new state from getter
clear_calls()
PantherDevtool.ToggleFreeBuild()
expect(cheat.ignoreBuildingCosts == true, "ToggleFreeBuild flipped")
expect(last_log_line():find("| ToggleFreeBuild | session=180023 | ok | state=true", 1, true) ~= nil,
    "ToggleFreeBuild state logged")

-- ToggleSuperShips
clear_calls()
PantherDevtool.ToggleSuperShips()
expect(cheat.superShipSpeed == true, "ToggleSuperShips flipped")
expect(last_log_line():find("| ToggleSuperShips | session=180023 | ok | state=true", 1, true) ~= nil,
    "ToggleSuperShips state logged")

-- FinishShip
clear_calls()
PantherDevtool.FinishShip()
expect(last_call() == "SkipShip()", "FinishShip call")

-- SkipMonumentPhase
clear_calls()
PantherDevtool.SkipMonumentPhase()
expect(last_call() == "SkipMonument()", "SkipMonumentPhase call")

-- ToggleUpgradeChecks (no getter in lua_api, logged plain ok)
clear_calls()
PantherDevtool.ToggleUpgradeChecks()
expect(last_call() == "ToggleUpgradeCheck()", "ToggleUpgradeChecks call")
expect(last_log_line():find("| ToggleUpgradeChecks | session=180023 | ok", 1, true) ~= nil,
    "ToggleUpgradeChecks ok log")

-- BuildRegionKontor
clear_calls()
PantherDevtool.BuildRegionKontor()
expect(last_call() == "startBuild(1010517)", "BuildRegionKontor Old World GUID")

-- AddCoins
clear_calls()
PantherDevtool.AddCoins()
expect(last_call() == "MetaStorage.AddAmount(1010017,10000000)", "AddCoins call")

-- AddResearch
clear_calls()
PantherDevtool.AddResearch()
expect(last_call() == "MetaStorage.AddAmount(119392,100000)", "AddResearch call")

-- FinishResearch
clear_calls()
PantherDevtool.FinishResearch()
expect(last_call() == "FinishResearch()", "FinishResearch call")

-- ToggleFertilities
clear_calls()
PantherDevtool.ToggleFertilities()
expect(last_log_line():find("| ToggleFertilities | session=180023 | ok | state=true", 1, true) ~= nil,
    "ToggleFertilities state logged")

-- ToggleProductivity
clear_calls()
PantherDevtool.ToggleProductivity()
expect(last_log_line():find("| ToggleProductivity | session=180023 | ok | state=true", 1, true) ~= nil,
    "ToggleProductivity state logged")

-- ToggleElectricity
clear_calls()
PantherDevtool.ToggleElectricity()
expect(last_log_line():find("| ToggleElectricity | session=180023 | ok | state=true", 1, true) ~= nil,
    "ToggleElectricity state logged")

-- ShowMap
clear_calls()
PantherDevtool.ShowMap()
expect(last_call() == "ShowAll()", "ShowMap call")

-- QuickQuit
clear_calls()
PantherDevtool.QuickQuit()
expect(last_call() == "fastQuit()", "QuickQuit fastQuit call")
expect(last_log_line():find("| QuickQuit | session=180023 | ok", 1, true) ~= nil, "QuickQuit ok log")

-- AddInfluence: Current area path
clear_calls()
PantherDevtool.AddInfluence()
expect(last_call() == "Current.AddAmount(1010190,500)", "AddInfluence Current area path")

-- AddInfluence fallback: Current nil, CurrentSelectedArea
ts.Area.Current = nil
ts.Area.CurrentSelectedArea = make_area("Selected")
clear_calls()
PantherDevtool.AddInfluence()
expect(last_call() == "Selected.AddAmount(1010190,500)", "AddInfluence CurrentSelectedArea fallback")
expect(#calls == 1, "AddInfluence fallback did not call MetaStorage")

-- FillStorage fallback: Current nil, CurrentSelectedArea
clear_calls()
PantherDevtool.FillStorage()
expect(last_call() == "Selected.AddAmount(5000)", "FillStorage CurrentSelectedArea fallback")

-- AddInfluence fallback: both nil -> MetaStorage
ts.Area.Current = nil
ts.Area.CurrentSelectedArea = nil
clear_calls()
PantherDevtool.AddInfluence()
expect(last_call() == "MetaStorage.AddAmount(1010190,500)", "AddInfluence MetaStorage fallback")

-- FillStorage both nil -> no_area, no error
clear_calls()
PantherDevtool.FillStorage()
expect(#calls == 0, "FillStorage no area makes no call")
expect(last_log_line():find("| FillStorage | session=180023 | ok | no_area", 1, true) ~= nil,
    "FillStorage no_area logged")

-- No selection paths
ts.Selection.Object = nil
clear_calls()
PantherDevtool.FinishShip()
expect(last_log_line():find("| FinishShip | session=180023 | ok | no_selection", 1, true) ~= nil,
    "FinishShip no_selection logged")
PantherDevtool.SkipMonumentPhase()
expect(last_log_line():find("| SkipMonumentPhase | session=180023 | ok | no_selection", 1, true) ~= nil,
    "SkipMonumentPhase no_selection logged")

-- Error path: pcall error text logged, function does not throw
ts.Discovery.ShowAll = function() error("stub boom") end
local okcall = pcall(function() PantherDevtool.ShowMap() end)
expect(okcall == true, "ShowMap error swallowed")
expect(last_log_line():find("| ShowMap | session=180023 | error=", 1, true) ~= nil,
    "ShowMap error line has error=")
expect(last_log_line():find("stub boom", 1, true) ~= nil, "ShowMap error line carries pcall error text")

-- Session fallback -> "?"
ts.Discovery.ShowAll = function() rec("ShowAll") end
session.getSessionGUID = function() error("no session") end
PantherDevtool.ShowMap()
expect(last_log_line():find("| session=? | ok", 1, true) ~= nil, "session fallback logged as ?")

-- Log format check on every line
local bad = 0
for line in read_log():gmatch("[^\n]+") do
    if line:match("^%d%d%d%d%-%d%d%-%d%d %d%d:%d%d:%d%d | [%w]+ | session=") == nil then
        bad = bad + 1
    end
end
expect(bad == 0, "all log lines match time | key | session | status")

-- All 17 exposed functions exist
local count = 0
for _, name in ipairs({
    "FillHouses", "ToggleFreeBuild", "FillStorage", "ToggleSuperShips",
    "FinishShip", "SkipMonumentPhase", "ToggleUpgradeChecks", "BuildRegionKontor",
    "AddCoins", "AddResearch", "FinishResearch", "ToggleFertilities",
    "ToggleProductivity", "ToggleElectricity", "ShowMap", "AddInfluence", "QuickQuit",
}) do
    assert(type(PantherDevtool[name]) == "function", "missing function " .. name)
    count = count + 1
end
expect(count == 17, "all 17 functions exposed")

-- Log cap: 600 lines trimmed below 500 after one more call
do
    local f = assert(io.open(log_path, "w"))
    for i = 1, 600 do f:write("old line " .. i .. "\n") end
    f:close()
end
PantherDevtool.AddCoins()
local final_count = log_line_count()
expect(final_count < 500, "log kept below 500 lines after trim (got " .. final_count .. ")")
expect(final_count == 401, "trim kept last 400 plus new line")

print("ALL STUB TESTS PASSED")
