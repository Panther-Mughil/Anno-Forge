-- DEBUG 2026-11-18 - DIAGNOSTIC ONLY.
-- Observer for the Marudia unlock/relock bug.
-- Run by trigger 2001202291 (DEBUG observe New World) once per second while
-- the New World (180025) is the active session.
-- Appends one line per fire to logs/loh_trigger_debug.txt.
-- Unlocks and locks nothing. Delete with the matching trigger when done.

local TAG = "new_world_observer"

local function probe_session(peer)
    local ok, value = pcall(ts.MetaGameManager.GetActiveSessionGUIDOfPeerInt, peer)
    if ok then
        return tostring(value)
    end
    return "ERR:" .. tostring(value)
end

local function probe_unlock(guid)
    local ok, value = pcall(ts.Unlock.GetIsUnlocked, guid)
    if ok then
        return tostring(value)
    end
    return "ERR:" .. tostring(value)
end

local handle = io.open("logs/loh_trigger_debug.txt", "a")
if handle then
    handle:write(string.format(
        "%s tag=%s peer0_session=%s peer1_session=%s uzhavar_cat=%s vanigar_cat=%s chain=%s population=%s\n",
        os.date("%Y-%m-%d %H:%M:%S"),
        TAG,
        probe_session(0),
        probe_session(1),
        probe_unlock(2001202150),
        probe_unlock(2001202151),
        probe_unlock(2001202160),
        probe_unlock(2001202020)))
    handle:close()
end
