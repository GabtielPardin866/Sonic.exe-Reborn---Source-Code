function onCreate()
    makeLuaSprite('Overlay', 'exe/Overlay3', -175, -75)
    scaleObject('Overlay', 0.8, 0.8)
    setObjectCamera('Overlay', 'hud')
end

function onStepHit()
    if curStep == 1186 then -- Replace with your desired start step
        addLuaSprite('Overlay', false)
    end

    if curStep == 1439 then -- Replace with your desired end step
        removeLuaSprite('Overlay', true)
    end
end