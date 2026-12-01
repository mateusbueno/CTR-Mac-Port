-- FrameMS for CTR Native
-- Lua port of the CTR-ModSDK "FrameMS" module: shows how many milliseconds
-- the last game frame took (gGT->elapsedTimeMS) in the bottom-left corner.

local OFF_ELAPSED_MS = 0x58

mod.hook("onRender", function()
    local gGT = mod.getGameTracker()
    if not gGT then return end
    local ms = mod.readS32(gGT, OFF_ELAPSED_MS)
    if ms > 999 then ms = 999 end
    if ms < 0 then ms = 0 end
    mod.drawText(string.format("%03d", ms), 10, 200, 1, 0)
end)
