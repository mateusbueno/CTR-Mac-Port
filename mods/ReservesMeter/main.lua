-- Reserves Meter for CTR Native
-- Lua port of the CTR-ModSDK "ReservesMeter" module (1P only, driver 0).
-- Draws a horizontal bar showing the current turbo reserves.
-- Colors: red (< 1600), yellow (< 3840), green (more), blue (bar full).

local POS_X, POS_Y = 495, 163   -- bottom-right corner of the bar (PS1 512x216 space)
local W, H = 49, 3              -- inner bar size (same as the original)
local FULL = 8400               -- reserves value that fills the bar (0x960 / 14 * 49)

local function isRacing()
    return mod.getGameMode() & 0x02 ~= 0 and mod.getGameMode() & 0x10 == 0
end

mod.hook("onRender", function()
    if not isRacing() or mod.getNumPlayers() ~= 1 then return end
    local d = mod.getDriver(0)
    if not d or not d.valid then return end

    local x0, y0 = POS_X - W, POS_Y - H
    -- border + dark background
    mod.drawRect(x0 - 1, y0 - 1, W + 2, H + 2, 255, 255, 255, 255)
    mod.drawRect(x0, y0, W, H, 128, 128, 128, 255)

    local r = d.reserves
    local w = (r * 14) // 2400
    if w < 0 then w = 0 end
    local cr, cg, cb = 255, 0, 0
    if r > 1600 then
        if r < 3840 then cr, cg, cb = 255, 255, 0 else cr, cg, cb = 0, 255, 0 end
    end
    if w >= W then w = W; cr, cg, cb = 0, 128, 255 end
    if w > 0 then mod.drawRect(POS_X - w, y0, w, H, cr, cg, cb, 255) end
end)
