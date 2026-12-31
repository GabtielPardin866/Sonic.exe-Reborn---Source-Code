function onCreate()
	makeLuaSprite('whitebg', '', -10000, -10000)
	makeGraphic('whitebg', 20000, 20000, 'c0443c')
	addLuaSprite('whitebg', false)

	makeAnimatedLuaSprite('gf', 'characters/badgf', 200, -50);
	addAnimationByPrefix('gf', 'idle', 'badgf idle', 24, false);
	scaleObject('gf', 0.5, 0.5);
	addLuaSprite('gf');
end
function onStartCountdown()
function onBeatHit()
    if curBeat % 2 == 0 then
        objectPlayAnimation('gf','idle',false)
    end
end
end

