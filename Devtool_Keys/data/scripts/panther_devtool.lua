-- Panther Test Tools: own test keys, for Land of Harvests development only.
-- Never bundled with a release.
--
-- Loaded by the timer trigger "Panther Test Tools Script Start"
-- (2001210000, data/config/export/main/asset/assets.xml), which runs this
-- script every 1000 ms; after the first run it returns at once.
-- The only global this script writes is PantherDevtool.
-- Every function guards its own state, so a wrong selection does nothing and
-- raises no error.

if PantherDevtool ~= nil then return end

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

local function FillHouses()
    pcall(function()
        ts.AreaManager.AreaPopulation.SetFillAllResidencesOnIsland()
    end)
end

local function ToggleFreeBuild()
    pcall(function()
        ts.Cheat.GlobalCheats.ToggleIgnoreBuildingCosts()
    end)
end

local function FillStorage()
    pcall(function()
        local area = ts.Area.Current
        if area == nil then return end
        local economy = area.Economy
        if economy == nil then return end
        local woodCapacity = economy.GetStorageCapacity(120008)
        local oilCapacity = economy.GetStorageCapacity(1010566)
        if woodCapacity == nil then woodCapacity = 0 end
        if oilCapacity == nil then oilCapacity = 0 end
        local capacity = woodCapacity
        if oilCapacity > capacity then capacity = oilCapacity end
        if capacity > 0 then
            economy.AddAmount(capacity)
        end
    end)
end

local function ToggleSuperShips()
    pcall(function()
        ts.Cheat.GlobalCheats.ToggleSuperShipSpeed()
    end)
end

local function FinishShip()
    pcall(function()
        local selected = ts.Selection.Object
        if selected == nil then return end
        local shipyard = selected.Shipyard
        if shipyard == nil then return end
        shipyard.SetCheatSkipRemainingTime()
    end)
end

local function SkipMonumentPhase()
    pcall(function()
        local selected = ts.Selection.Object
        if selected == nil then return end
        local monument = selected.Monument
        if monument == nil then return end
        monument.SetCheatUpgradeMicro()
    end)
end

local function ToggleUpgradeChecks()
    pcall(function()
        ts.Cheat.GlobalCheats.ToggleUpgradeCheck()
    end)
end

local function BuildRegionKontor()
    pcall(function()
        local guid = RegionKontor[session.getSessionGUID()]
        if guid == nil or guid == 0 then return end
        game.startBuild(guid)
    end)
end

local function AddCoins()
    pcall(function()
        ts.Economy.MetaStorage.AddAmount(1010017, 10000000)
    end)
end

local function AddResearch()
    pcall(function()
        ts.Economy.MetaStorage.AddAmount(119392, 100000)
    end)
end

local function FinishResearch()
    pcall(function()
        ts.Research.SetSkipCraftingTimeCheat()
    end)
end

local function ToggleFertilities()
    pcall(function()
        ts.Cheat.GlobalCheats.ToggleIgnoreFertilities()
    end)
end

local function ToggleProductivity()
    pcall(function()
        ts.Cheat.GlobalCheats.ToggleProductivity()
    end)
end

local function ToggleElectricity()
    pcall(function()
        ts.Cheat.GlobalCheats.ToggleElectricity()
    end)
end

local function ShowMap()
    pcall(function()
        ts.Discovery.ShowAll()
    end)
end

local function AddInfluence()
    pcall(function()
        ts.Economy.MetaStorage.AddAmount(1010190, 500)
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
}
