-- Panther Test Tools: own test keys, for Land of Harvests development only.
-- Never bundled with a release.
--
-- Loaded by the timer trigger "Panther Test Tools Script Start"
-- (2001210000, data/config/export/main/asset/assets.xml), which runs this
-- script every 1000 ms; after the first run it returns at once.
-- The only global this script writes is PantherDevtool.
-- Every key function runs under pcall and writes one line to
-- logs/panther_devtool_log.txt (time | key | session | ok or error, plus the
-- new cheat state after a toggle where the game offers a getter). The log is
-- trimmed to stay below 500 lines. A wrong selection does nothing and raises
-- no error.

if PantherDevtool ~= nil then return end

-- Log file setup, copied from Session Based Regions (SBR2_log.txt):
-- probe "logs" (game folder) once, fall back to Documents/Anno 1800/logs.
local LOG_STATE = _G.PANTHER_DEVTOOL_LOG_STATE
if not LOG_STATE then
    LOG_STATE = { dir = "logs", alt = nil, no_write = false }
    do
        local function try_dir(dir)
            local ok, f = pcall(function() return io.open(dir .. "/panther_devtool_probe.tmp", "a") end)
            if ok and f then
                pcall(function() f:close() end)
                pcall(function() os.remove(dir .. "/panther_devtool_probe.tmp") end)
                return true
            end
            return false
        end
        local home = nil
        local okh, hv = pcall(function() return os.getenv("USERPROFILE") end)
        if okh and type(hv) == "string" and hv ~= "" then home = hv end
        if not home then
            local okh2, hv2 = pcall(function() return os.getenv("HOME") end)
            if okh2 and type(hv2) == "string" and hv2 ~= "" then home = hv2 end
        end
        local alt_root = nil
        if home then alt_root = home .. "/Documents/Anno 1800/logs" end
        if try_dir("logs") then
            LOG_STATE.dir = "logs"
            LOG_STATE.alt = alt_root
        elseif alt_root and try_dir(alt_root) then
            LOG_STATE.dir = alt_root
            LOG_STATE.alt = "logs"
        else
            LOG_STATE.no_write = true
            LOG_STATE.alt = alt_root
        end
    end
    _G.PANTHER_DEVTOOL_LOG_STATE = LOG_STATE
end

local LOGFILE = LOG_STATE.dir .. "/panther_devtool_log.txt"
local MAX_LINES = 499
local KEEP_LINES = 400

local function log_stamp()
    local ok, s = pcall(function() return os.date("%Y-%m-%d %H:%M:%S") end)
    if ok and type(s) == "string" and s ~= "" then return s end
    return "0000-00-00 00:00:00"
end

local function log_clean(value)
    local s = tostring(value or "")
    s = s:gsub("[%c]", " ")
    s = s:gsub("|", "/")
    if #s > 200 then s = s:sub(1, 200) end
    return s
end

local function session_key()
    local ok, guid = pcall(function() return session.getSessionGUID() end)
    if ok and guid ~= nil then return tostring(guid) end
    return "?"
end

local function trim_log()
    local read = io.open(LOGFILE, "r")
    if not read then return end
    local text = read:read("*a") or ""
    read:close()
    local lines = {}
    for line in text:gmatch("[^\n]+") do lines[#lines + 1] = line end
    if #lines >= MAX_LINES then
        local keep = KEEP_LINES
        local start = #lines - keep + 1
        if start < 1 then start = 1 end
        local kept = {}
        for i = start, #lines do kept[#kept + 1] = lines[i] end
        local out = io.open(LOGFILE, "w")
        if out then
            out:write(table.concat(kept, "\n") .. "\n")
            out:close()
        end
    end
end

local function log_write(line)
    if LOG_STATE.no_write then return false end
    local wrote = false
    pcall(function()
        trim_log()
        local f = io.open(LOGFILE, "a")
        if f then
            f:write(line .. "\n")
            f:close()
            wrote = true
        end
    end)
    return wrote
end

local function run(key, fn)
    local ok, result = pcall(fn)
    local line = log_stamp() .. " | " .. key .. " | session=" .. session_key() .. " | "
    if ok then
        if result ~= nil and tostring(result) ~= "" then
            line = line .. "ok | " .. log_clean(result)
        else
            line = line .. "ok"
        end
    else
        line = line .. "error=" .. log_clean(result)
    end
    log_write(line)
    return ok
end

local RegionKontor =
{
    [180023] = 1010517,     -- The Old World (Europe_Session)
    [110934] = 1010517,     -- Cape Trelawney (SunkenTreasures_Session)
    [180025] = 101290,      -- The New World (SouthAmerica_Session)
    [24734] = 101290,       -- Isles of Purgation (Scenario02Session)
    [655] = 101290,         -- La Xultuna (GGJSession)
    [180045] = 112659,      -- The Arctic (Arctic Session)
    [112132] = 114626,      -- Enbesa (African_Session)
    [2001202000] = 2001202007, -- Marudia (Land of Harvests)
    [2001203300] = 2001203302, -- Zinjira (The Clove Monsoon)
    [133700000] = 1447900,  -- New Horizons (only when that mod's session is active)
}

-- Current island economy, falling back to the island of the selected object.
-- Returns nil when neither area is available.
local function area_economy()
    local ok, economy = pcall(function()
        local area = ts.Area.Current
        if area ~= nil then return area.Economy end
        return nil
    end)
    if ok and economy ~= nil and type(economy.AddAmount) == "function" then
        return economy
    end
    ok, economy = pcall(function()
        local area = ts.Area.CurrentSelectedArea
        if area ~= nil then return area.Economy end
        return nil
    end)
    if ok and economy ~= nil and type(economy.AddAmount) == "function" then
        return economy
    end
    return nil
end

local function FillHouses()
    return run("FillHouses", function()
        ts.AreaManager.AreaPopulation.SetFillAllResidencesOnIsland()
    end)
end

local function ToggleFreeBuild()
    return run("ToggleFreeBuild", function()
        ts.Cheat.GlobalCheats.ToggleIgnoreBuildingCosts()
        return "state=" .. tostring(ts.Cheat.GlobalCheats.GetIgnoreBuildingCosts())
    end)
end

local function FillStorage()
    return run("FillStorage", function()
        local economy = area_economy()
        if economy == nil then return "no_area" end
        economy.AddAmount(5000)
    end)
end

local function ToggleSuperShips()
    return run("ToggleSuperShips", function()
        ts.Cheat.GlobalCheats.ToggleSuperShipSpeed()
        return "state=" .. tostring(ts.Cheat.GlobalCheats.GetSuperShipSpeedEnabled())
    end)
end

local function FinishShip()
    return run("FinishShip", function()
        local selected = ts.Selection.Object
        if selected == nil then return "no_selection" end
        local shipyard = selected.Shipyard
        if shipyard == nil then return "no_shipyard" end
        shipyard.SetCheatSkipRemainingTime()
    end)
end

local function SkipMonumentPhase()
    return run("SkipMonumentPhase", function()
        local selected = ts.Selection.Object
        if selected == nil then return "no_selection" end
        local monument = selected.Monument
        if monument == nil then return "no_monument" end
        monument.SetCheatUpgradeMicro()
    end)
end

local function ToggleUpgradeChecks()
    return run("ToggleUpgradeChecks", function()
        ts.Cheat.GlobalCheats.ToggleUpgradeCheck()
    end)
end

local function BuildRegionKontor()
    return run("BuildRegionKontor", function()
        local guid = RegionKontor[session.getSessionGUID()]
        if guid == nil or guid == 0 then return "no_kontor_for_session" end
        game.startBuild(guid)
    end)
end

local function AddCoins()
    return run("AddCoins", function()
        ts.Economy.MetaStorage.AddAmount(1010017, 10000000)
    end)
end

local function AddResearch()
    return run("AddResearch", function()
        ts.Economy.MetaStorage.AddAmount(119392, 100000)
    end)
end

local function FinishResearch()
    return run("FinishResearch", function()
        ts.Research.SetSkipCraftingTimeCheat()
    end)
end

local function ToggleFertilities()
    return run("ToggleFertilities", function()
        ts.Cheat.GlobalCheats.ToggleIgnoreFertilities()
        return "state=" .. tostring(ts.Cheat.GlobalCheats.GetIgnoreFertilities())
    end)
end

local function ToggleProductivity()
    return run("ToggleProductivity", function()
        ts.Cheat.GlobalCheats.ToggleProductivity()
        return "state=" .. tostring(ts.Cheat.GlobalCheats.GetIsProductivityCheated())
    end)
end

local function ToggleElectricity()
    return run("ToggleElectricity", function()
        ts.Cheat.GlobalCheats.ToggleElectricity()
        return "state=" .. tostring(ts.Cheat.GlobalCheats.GetIsElectricityCheated())
    end)
end

local function ShowMap()
    return run("ShowMap", function()
        ts.Discovery.ShowAll()
    end)
end

local function AddInfluence()
    return run("AddInfluence", function()
        local economy = area_economy()
        if economy ~= nil then
            economy.AddAmount(1010190, 500)
            return "area"
        end
        ts.Economy.MetaStorage.AddAmount(1010190, 500)
        return "meta"
    end)
end

local function QuickQuit()
    return run("QuickQuit", function()
        game.fastQuit()
    end)
end

PantherDevtool =
{
    FillHouses = FillHouses,
    ToggleFreeBuild = ToggleFreeBuild,
    FillStorage = FillStorage,
    ToggleSuperShips = ToggleSuperShips,
    FinishShip = FinishShip,
    SkipMonumentPhase = SkipMonumentPhase,
    ToggleUpgradeChecks = ToggleUpgradeChecks,
    BuildRegionKontor = BuildRegionKontor,
    AddCoins = AddCoins,
    AddResearch = AddResearch,
    FinishResearch = FinishResearch,
    ToggleFertilities = ToggleFertilities,
    ToggleProductivity = ToggleProductivity,
    ToggleElectricity = ToggleElectricity,
    ShowMap = ShowMap,
    AddInfluence = AddInfluence,
    QuickQuit = QuickQuit,
}
