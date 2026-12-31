function onCreate()
    makeAnimatedLuaSprite('HogFlash','gradglitch',0,0)
    addAnimationByPrefix('HogFlash','glitch','grad',30,false)
    setProperty('HogFlash.alpha',1)
    scaleObject('HogFlash',1,1)
    setObjectCamera('HogFlash','other')
end
function onUpdate()
    if getProperty('HogFlash.animation.curAnim.finished') == true then
        removeLuaSprite('HogFlash',false)
    end
end
function onEvent(name,v1)
    if name == 'HogSlowFlashinShit' then
        addLuaSprite('HogFlash',true)
        objectPlayAnimation('HogFlash','glitch',true)
    end
end