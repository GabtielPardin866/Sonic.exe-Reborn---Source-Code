function onCreate()
	precacheImage('subterfuge/BG1');
	precacheImage('subterfuge/BG2');
	precacheImage('subterfuge/BG3');
	precacheImage('subterfuge/FX');
	precacheImage('evil');

	makeLuaSprite('FX2', 'black_vignette', 0, 0);
	scaleObject('FX2', 1, 1);
	setProperty('FX2.antialiasing', true);
	addLuaSprite('FX2', false);
	setObjectCamera('FX2', 'other')

	makeLuaSprite('flashingshit', '', -300, -300);
	makeGraphic('flashingshit',1920,1080,'FFFFFF')
	addLuaSprite('flashingshit', true);
	setLuaSpriteScrollFactor('flashingshit',0,0)
	setProperty('flashingshit.scale.x',2)
	setProperty('flashingshit.scale.y',2)
	setProperty('flashingshit.alpha',0)

	makeLuaSprite('evil bg', 'subterfuge/toes', -1480, -680);
	scaleObject('evil bg', 0.5, 0.5);
	setProperty('evil bg.antialiasing', true);
	addLuaSprite('evil bg', false);

	makeLuaSprite('evil bg red', 'subterfuge/redtoes', -1480, -680);
	scaleObject('evil bg red', 0.5, 0.5);
	setProperty('evil bg red.antialiasing', true);
	addLuaSprite('evil bg red', false);
	setProperty('evil bg red.visible', false)

	makeLuaSprite('evil bg 2', 'subterfuge/evil', -1480, -680);
	scaleObject('evil bg 2', 0.7, 0.7);
	setProperty('evil bg 2.antialiasing', true);
	addLuaSprite('evil bg 2', false);
	setProperty('evil bg 2.visible', false)

	makeAnimatedLuaSprite('bg2', 'subterfuge/BG2', -1480, -1100);
	addAnimationByPrefix('bg2','Bfry Fire', 'Bfry Fire', 24, true);
	scaleObject('bg2', 1.8, 3);
	setProperty('bg2.antialiasing', true);
	setProperty('bg2.alpha', 0.6);
	addLuaSprite('bg2', false);

	makeAnimatedLuaSprite('bg3', 'subterfuge/BG3', -1480, -1150);
	addAnimationByPrefix('bg3','cieloburn', 'cieloburn', 24, true);
	scaleObject('bg3', 1.8, 3);
	setProperty('bg3.antialiasing', true);
	setProperty('bg3.alpha', 0.3);
	addLuaSprite('bg3', false);

	makeAnimatedLuaSprite('FX', 'subterfuge/FX', -1480, -430);
	addAnimationByPrefix('FX','particles', 'particles', 24, true);
	scaleObject('FX', 1.2, 1.2);
	setProperty('FX.antialiasing', true);
	addLuaSprite('FX', false);
	setObjectOrder('FX', 7);

	makeLuaSprite('separacion', 'subterfuge/separacion', -1470, -400);
	scaleObject('separacion', 1.2, 1.2);
	addLuaSprite('separacion', true);
	setObjectOrder('separacion', 8);

	setProperty('bg1.visible', true);
	setProperty('bg2.visible', false);
	setProperty('bg3.visible', false);
	setProperty('separacion.visible', false);
	setProperty('FX.visible', false);
end

function onBeatHit()
	if beatOne == true then
		triggerEvent('Add Camera Zoom', 0.070, 0.01)
	end
	if beatOne == false then
		triggerEvent('Add Camera Zoom', 0, 0)
	end

	if beatTwo == true then
		triggerEvent('Add Camera Zoom', 0.090, 0.01)
	end
	if beatTwo == false then
		triggerEvent('Add Camera Zoom', 0, 0)
	end

	if beatThree == true then
		triggerEvent('Add Camera Zoom', 0.110, 0.01)
	end
	if beatThree == false then
		triggerEvent('Add Camera Zoom', 0, 0)
	end

	if beatFour == true then
		triggerEvent('Add Camera Zoom', 0.130, 0.01)
	end
	if beatFour == false then
		triggerEvent('Add Camera Zoom', 0, 0)
	end
end

function onStepHit()
	if curStep == 745 then
	setProperty('flashingshit.color', getColorFromHex('565656'))
	setProperty('flashingshit.alpha', 1);
	doTweenAlpha('Flash1','flashingshit',0,1.0,'linear')
	
	setProperty('bg1.visible', false);
	setProperty('bg2.visible', true);
	setProperty('FX.visible', true);
	setProperty('evil bg.visible', false)
	setProperty('evil bg red.visible', true)
	beatOne = true
	end

	if curStep == 1588 then
	beatOne = false
	beatTwo = true
	end
	if curStep == 1520 then
	beatTwo = false
	end

	if curStep == 1588 then
	setProperty('flashingshit.color', getColorFromHex('565656'))
	setProperty('flashingshit.alpha', 1);
	doTweenAlpha('Flash1','flashingshit',0,1.0,'linear')
	
	setProperty('bg2.visible', false);
	setProperty('bg3.visible', true);
	setProperty('evil bg red.visible', false)
	setProperty('evil bg 2.visible', true)
	setProperty('separacion.visible', true);
	setProperty('FX.visible', false);
	beatThree = true
	end

	if curStep == 1810 then
	beatThree = false
	end
	if curStep == 1832 then
	beatFour = true
	end
	if curStep == 2057 then
	beatFour = false
	end
end