-- Input Display for CTR Native
-- Lua port of the CTR-ModSDK "InputDisplay" module. Shows player 1's buttons
-- and left stick in the bottom-left corner (PS1 512x216 space).

local B = mod.BUTTONS
local BUTTONS = {
    { "*", B.CROSS,    80, 187 },
    { "[", B.SQUARE,   68, 180 },
    { "@", B.CIRCLE,   92, 180 },
    { "^", B.TRIANGLE, 80, 173 },
    { "1", B.R1,       80, 160 },
    { "2", B.R2,       80, 150 },
    { "1", B.L1,       20, 160 },
    { "2", B.L2,       20, 150 },
    { "-", B.START,    51, 180 },
}

mod.hook("onRender", function()
    local mode = mod.getGameMode()
    if mode & 0x02 == 0 then return end -- only while racing
    local pad = mod.getGamepad(0)
    if not pad or not pad.valid then return end

    for _, b in ipairs(BUTTONS) do
        local label, mask, x, y = b[1], b[2], b[3], b[4]
        if (pad.held & mask) == mask then
            mod.drawText(label, x, y, 2, 0)
        else
            mod.drawText(".", x + 3, y - 2, 2, 0)
        end
    end

    -- left stick: center dot + moving dot (raw 0..255 like the PS1 pad)
    mod.drawText(".", 23, 178, 2, 0)
    local rx, ry = pad.stickLX + 128, pad.stickLY + 128
    mod.drawText(".", rx // 9 + 9, ry // 16 + 170, 2, 0)
end)
