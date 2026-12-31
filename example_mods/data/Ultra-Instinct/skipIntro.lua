-- Hold SPACE to skip to step 635 (Freeplay only).
local TARGET_STEP = 634
local TARGET_TIME = 59539
local HOLD_TIME = 3

local target = -1
local held = 0

function onSongStart()
    if isStoryMode or not getPropertyFromClass('PlayState', 'bootedFromFreeplay') then return end
    target = TARGET_TIME

    if target == nil or target <= getSongPosition() then
        target = -1
        return
    end

    makeLuaText('skipTxt', 'HOLD SPACE TO SKIP', screenWidth, 0, screenHeight - 70)
    setTextSize('skipTxt', 24)
    setTextFont('skipTxt', 'vcr.ttf')
    setTextBorder('skipTxt', 2, '000000')
    setObjectCamera('skipTxt', 'other')
    addLuaText('skipTxt')

    makeLuaSprite('skipBarBG', '', screenWidth / 2 - 150, screenHeight - 38)
    makeGraphic('skipBarBG', 300, 8, '000000')
    setObjectCamera('skipBarBG', 'other')
    addLuaSprite('skipBarBG', true)

    makeLuaSprite('skipBar', '', screenWidth / 2 - 148, screenHeight - 36)
    makeGraphic('skipBar', 296, 4, 'FFFFFF')
    setObjectCamera('skipBar', 'other')
    setProperty('skipBar.origin.x', 0)
    setProperty('skipBar.scale.x', 0)
    addLuaSprite('skipBar', true)

    for _, tag in ipairs({'skipTxt', 'skipBarBG', 'skipBar'}) do
        setProperty(tag .. '.alpha', 0)
        doTweenAlpha(tag .. 'In', tag, 1, 0.5, 'linear')
    end
end

local function hideSkip()
    target = -1
    for _, tag in ipairs({'skipTxt', 'skipBarBG', 'skipBar'}) do
        doTweenAlpha(tag .. 'Out', tag, 0, 0.4, 'linear')
    end
end

function onUpdatePost(elapsed)
    if target < 0 then return end
    if getSongPosition() >= target then
        hideSkip()
        return
    end

    if keyboardPressed('SPACE') then
        held = held + elapsed
    else
        held = math.max(0, held - elapsed * 2)
    end
    setProperty('skipBar.scale.x', math.min(1, held / HOLD_TIME))

    if held >= HOLD_TIME then
        runHaxeCode('game.clearNotesBefore(' .. target .. '); game.setSongTime(' .. target .. ');')
        if flashingLights then cameraFlash('other', 'FFFFFF', 0.4, true) end
        hideSkip()
    end
end
