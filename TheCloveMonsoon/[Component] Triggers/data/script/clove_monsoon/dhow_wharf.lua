-- The Clove Monsoon - Dhow Wharf trade (Kaskazi premium buyer).
-- Runs from trigger 2001203354 "Zinjira Monsoon Start Kaskazi" through
-- ActionExecuteScript, once per Kaskazi start. No loop.
--
-- Mechanic: on Kaskazi (the dry monsoon) the Dhow Wharf buys stored Cloves
-- (2001203024) and Clove Oil (2001203027) from the player's current island
-- area at a premium, up to 50 Cloves and 25 Clove Oil per Kaskazi:
--   50 Cloves    x 40 coins = 2000 coins (BasePrice 40)
--   25 Clove Oil x 90 coins = 2250 coins (BasePrice 90)
-- Goods are removed from the current island area's storage
-- (ts.Area.Current.Economy.AddAmount with a negative amount); the coins are
-- paid into the player's global treasury (ts.Economy.MetaStorage.AddAmount
-- 1010017). Reads happen before any write, so no read-after-write tick
-- delay is involved. Every ts call is wrapped in pcall; a failure logs and
-- returns quietly without raising into the trigger.
--
-- UNVERIFIED points:
--  * Whether this script's Area.Current / Economy calls behave as documented
--    when called from an ActionExecuteScript trigger context (the API index
--    and the modding guide document them from console/other contexts).
--  * Whether ts.Area.Current.Economy.AddAmount accepts a negative amount to
--    deduct goods (the documented call adds money; removal is unconfirmed).
--  * Whether ts.Area.GetIsCurrentAreaValidIsland() exists and answers true
--    while the player is over an island in Zinjira.
--  * Multiplayer: ActionExecuteScript runs once per local human and per coop
--    peer (CONFIRMED in the modding guide). There is no documented Lua way to
--    detect host/peer, so this script relies on the trigger's own
--    ConditionActiveSession 2001203300 (Zinjira) gate and logs the current
--    participant id. In a coop session the trade may run more than once.
--  * The in-game behaviour (menu/financial display) is untested; a game
--    launch is required to confirm the trade fires and pays once per Kaskazi.

local CLOVES = 2001203024
local CLOVE_OIL = 2001203027
local COINS = 1010017

local CLOVE_CAP = 50
local OIL_CAP = 25
local CLOVE_PRICE = 40
local OIL_PRICE = 90

local LOG_PATH = "logs/CloveMonsoon_dhow_wharf.log"

local function log_line(msg)
    local text = "[CloveMonsoon][DhowWharf] " .. tostring(msg)
    pcall(function() print(text) end)
    pcall(function()
        local f = io.open(LOG_PATH, "a")
        if f then
            f:write(text .. "\n")
            f:close()
        end
    end)
end

local function participant_id()
    local ok, id = pcall(function()
        if ts.Participants and ts.Participants.GetGetCurrentParticipantID then
            return ts.Participants.GetGetCurrentParticipantID()
        end
        return nil
    end)
    if ok and type(id) == "number" then return id end
    return nil
end

local function current_island_ok()
    local ok, result = pcall(function()
        if ts.Area and ts.Area.GetIsCurrentAreaValidIsland then
            return ts.Area.GetIsCurrentAreaValidIsland()
        end
        if ts.Area and ts.Area.IsCurrentAreaValidIsland ~= nil then
            return ts.Area.IsCurrentAreaValidIsland
        end
        return nil
    end)
    if ok and result ~= nil then return result == true or result == 1 end
    -- Getter unavailable or errored: let the Area.Current check decide.
    return true
end

local function positive_int(n)
    if type(n) ~= "number" then return 0 end
    n = math.floor(n)
    if n < 0 then return 0 end
    return n
end

local function run_trade()
    if not current_island_ok() then
        log_line("player not over a valid island; skipping Kaskazi trade")
        return
    end

    local area_ok, area = pcall(function() return ts.Area.Current end)
    local econ_ok, econ = false, nil
    if area_ok and area then
        econ_ok, econ = pcall(function() return area.Economy end)
    end
    if not (econ_ok and econ) then
        log_line("no current island area economy; skipping Kaskazi trade")
        return
    end

    local function storage_amount(product)
        local ok, amount = pcall(function() return econ.GetStorageAmount(product) end)
        if ok then return positive_int(amount) end
        log_line("GetStorageAmount failed for " .. tostring(product) .. ": " .. tostring(amount))
        return 0
    end

    local cloves_have = storage_amount(CLOVES)
    local oil_have = storage_amount(CLOVE_OIL)

    local cloves_sell = cloves_have
    if cloves_sell > CLOVE_CAP then cloves_sell = CLOVE_CAP end
    local oil_sell = oil_have
    if oil_sell > OIL_CAP then oil_sell = OIL_CAP end

    if cloves_sell <= 0 and oil_sell <= 0 then
        log_line("no Cloves or Clove Oil stored; nothing to sell")
        return
    end

    local cloves_sold, oil_sold = 0, 0

    if cloves_sell > 0 then
        local ok = pcall(function() econ.AddAmount(CLOVES, -cloves_sell) end)
        if ok then
            cloves_sold = cloves_sell
        else
            log_line("failed to deduct " .. tostring(cloves_sell) .. " Cloves")
        end
    end

    if oil_sell > 0 then
        local ok = pcall(function() econ.AddAmount(CLOVE_OIL, -oil_sell) end)
        if ok then
            oil_sold = oil_sell
        else
            log_line("failed to deduct " .. tostring(oil_sell) .. " Clove Oil")
        end
    end

    local total = cloves_sold * CLOVE_PRICE + oil_sold * OIL_PRICE
    if total <= 0 then
        log_line("nothing sold; skipping coin payment")
        return
    end

    local paid_ok = pcall(function()
        ts.Economy.MetaStorage.AddAmount(COINS, total)
    end)
    if not paid_ok then
        log_line("failed to pay " .. tostring(total) .. " coins after deducting goods")
        return
    end

    log_line("participant " .. tostring(participant_id())
        .. " sold " .. tostring(cloves_sold) .. " Cloves and "
        .. tostring(oil_sold) .. " Clove Oil for " .. tostring(total) .. " coins")
end

if system and system.start then
    local started = pcall(function()
        system.start(function()
            pcall(run_trade)
        end, "clove_monsoon_dhow_wharf")
    end)
    if not started then
        pcall(run_trade)
    end
else
    pcall(run_trade)
end
