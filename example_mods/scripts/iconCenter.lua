-- Keeps both health icons vertically centered on the health bar (every song).
-- The hudcam.lua scripts shrink the icons to 0.75, which left them lower than the bar.
local ICON_OFFSET_Y = 0 -- fine tune: positive = down

local function centerIcon(icon)
    local barCenter = getProperty('healthBar.y') + getProperty('healthBar.height') / 2
    -- the icon scales around its center, so its visual center is y - offset.y + frameHeight / 2
    local y = barCenter + getProperty(icon .. '.offset.y') - getProperty(icon .. '.frameHeight') / 2
    setProperty(icon .. '.y', y + ICON_OFFSET_Y)
end

function onUpdatePost(elapsed)
    centerIcon('iconP1')
    centerIcon('iconP2')
end
