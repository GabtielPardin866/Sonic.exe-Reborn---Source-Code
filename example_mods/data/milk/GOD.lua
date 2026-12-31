function onCreate()
    makeAnimatedLuaSprite('SunkDance','sunky/sunker' ,120, -90);
    addAnimationByPrefix('SunkDance','Dance','sunker',48,false)
    scaleObject('SunkDance',5,5)
        addLuaSprite('SunkDance',true)
    setProperty('SunkDance.alpha',0)
    setObjectCamera('SunkDance','other')
end
function onEvent(name)
    if curStep  ==  253 then
	doTweenAlpha('Sunk Fade', 'SunkDance', 0.6, 1, 'linear');
	end
    if curStep  ==  271 then
        removeLuaSprite('SunkDance',false)
	end
end
function onBeatHit()
      if curBeat % 1 == 0 then
        objectPlayAnimation('SunkDance','Dance',true)
	end
end
