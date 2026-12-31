function onCreate()
setProperty('skipCountdown', true);
	makeLuaSprite('BG', 'burning/stageNormal', -700, -500);
	addLuaSprite('BG', false);
	scaleObject('BG', 1.5,1.5);
	setProperty('BG.visible', true);
	
	makeLuaSprite('exeBG', 'burning/stageExe', -700, -500);
	addLuaSprite('exeBG', false);
	scaleObject('exeBG', 1.5,1.5);
	setProperty('exeBG.visible', false);
	
	makeLuaSprite('BlackFlash', 'dablack', -700, -300);
		scaleObject('BlackFlash', 3, 3);
		addLuaSprite('BlackFlash', true)
		setProperty('BlackFlash.alpha', 1);
	end

function onSongStart()
doTweenAlpha('Character Visibility', 'BlackFlash', 0,7, 'quadIn');
end

function onStepHit()--Nickobelit Lo Hizo :0
if curStep == 1791 then
setProperty('exeBG.visible', true);
setProperty('BG.visible', false);
end
if curStep == 2304 then
triggerEvent('Flash Camera',1.5)
setProperty('BG.visible', true);
setProperty('exeBG.visible', false);
end
end
