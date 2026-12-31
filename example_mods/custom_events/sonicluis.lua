function onCreate()
    isPaused = false

    makeAnimatedLuaSprite('songSonicLuis', 'sonicJUMPSCARE', 100, 0)
    addAnimationByPrefix('songSonicLuis', 'songSonicLuisAnim', 'sonicSPOOK', 24, false)
    setObjectCamera('songSonicLuis', 'other')
    scaleObject('songSonicLuis', 2, 2)
    setProperty('songSonicLuis.alpha', 0.001)
    setProperty('songSonicLuis.visible', false)
    addLuaSprite('songSonicLuis', true)
end

function hideLuisSpook()
    setProperty('songSonicLuis.alpha', 0.001)
    setProperty('songSonicLuis.visible', false)
end

function onUpdate()
    if isPaused or not getProperty('songSonicLuis.visible') then
        return
    end

    if getProperty('songSonicLuis.animation.curAnim.finished') then
        hideLuisSpook()
    end
end

function onEvent(name)
    if name ~= 'sonicluis' or isPaused then
        return
    end

    setProperty('songSonicLuis.visible', true)
    setProperty('songSonicLuis.alpha', 1)
    playSound('datOneSound', 1, 'songSonicLuisSound')
    objectPlayAnimation('songSonicLuis', 'songSonicLuisAnim', true)
    cameraShake('camGame', 0.025, 1)
    cameraShake('camHud', 0.025, 1)
end

function onPause()
    isPaused = true
    hideLuisSpook()
    stopSound('songSonicLuisSound')
end

function onResume()
    isPaused = false
end

function onDestroy()
    stopSound('songSonicLuisSound')
    removeLuaSprite('songSonicLuis', false)
end