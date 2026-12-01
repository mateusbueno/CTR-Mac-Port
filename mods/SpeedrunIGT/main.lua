-- Speedrun IGT for CTR Native
-- Simplified Lua port of the CTR-ModSDK "SpeedrunIGT" module.
-- Adds a running in-game timer that only counts while racing (not while
-- loading, in menus or paused), accumulated over the whole session.
-- The total is saved to the mod's files/ folder when a race ends.
-- Reset: hold L1 + R1 + SELECT on the pause menu.

local B = mod.BUTTONS
local OFF_ELAPSED_MS = 0x58
local total = 0       -- milliseconds
local wasRacing = false

local function fmt(ms)
    local h = ms // 3600000
    local m = (ms // 60000) % 60
    local s = (ms // 1000) % 60
    local f = ms % 1000
    if h > 0 then return string.format("%d:%02d:%02d.%03d", h, m, s, f) end
    return string.format("%02d:%02d.%03d", m, s, f)
end

mod.hook("onInit", function()
    local saved = mod.readFile("igt.txt")
    total = tonumber(saved or "") or 0
    mod.log("SpeedrunIGT loaded, total=" .. fmt(total))
end)

mod.hook("onUpdate", function()
    local mode = mod.getGameMode()
    local racing = (mode & 0x02) ~= 0
    local paused = (mode & 0x10) ~= 0
    local gGT = mod.getGameTracker()
    if racing and not paused and gGT then
        local ms = mod.readS32(gGT, OFF_ELAPSED_MS)
        if ms > 0 and ms < 1000 then total = total + ms end
    end
    if wasRacing and not racing then
        mod.writeFile("igt.txt", tostring(total))
    end
    wasRacing = racing

    if paused then
        local pad = mod.getGamepad(0)
        local combo = B.L1 | B.R1 | B.SELECT
        if pad and pad.valid and (pad.held & combo) == combo then
            total = 0
            mod.writeFile("igt.txt", "0")
        end
    end
end)

mod.hook("onRender", function()
    local mode = mod.getGameMode()
    if (mode & 0x02) == 0 then return end
    mod.drawText("IGT " .. fmt(total), 8, 8, 2, 0)
end)
