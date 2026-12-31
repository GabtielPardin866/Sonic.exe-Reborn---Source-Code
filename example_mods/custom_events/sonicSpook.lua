function onCreate()
    isPaused = false

    makeAnimatedLuaSprite('songSonicSpook', 'exe/sonicJUMPSCARE2', 100, 0)
    addAnimationByPrefix('songSonicSpook', 'songSonicSpookAnim', 'sonicSPOOK', 24, false)
    setObjectCamera('songSonicSpook', 'other')
    scaleObject('songSonicSpook', 1.2, 1.2)
    setProperty('songSonicSpook.alpha', 0.001)
    setProperty('songSonicSpook.visible', false)
    addLuaSprite('songSonicSpook', true)
end

function hideSpook()
    setProperty('songSonicSpook.alpha', 0.001)
    setProperty('songSonicSpook.visible', false)
end

function onUpdate()
    if isPaused or not getProperty('songSonicSpook.visible') then
        return
    end

    if getProperty('songSonicSpook.animation.curAnim.finished') then
        hideSpook()
    end
end

function onEvent(name)
    if name ~= 'sonicSpook' or isPaused then
        return
    end

    setProperty('songSonicSpook.visible', true)
    setProperty('songSonicSpook.alpha', 1)
    playSound('datOneSound', 1, 'songSonicSpookSound')
    objectPlayAnimation('songSonicSpook', 'songSonicSpookAnim', true)
    cameraShake('camGame', 0.025, 1)
    cameraShake('camHud', 0.025, 1)
end

function onPause()
    isPaused = true
    hideSpook()
    stopSound('songSonicSpookSound')
end

function onResume()
    isPaused = false
end

function onDestroy()
    stopSound('songSonicSpookSound')
    removeLuaSprite('songSonicSpook', false)
end