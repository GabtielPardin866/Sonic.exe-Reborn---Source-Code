local pov = false;

function onCreate()
	setPropertyFromClass('GameOverSubstate', 'characterName', 'bf-sl4sh-death');
	addCharacterToList('sl4sh-front', 'dad');
	precacheImage('stages/sl4sh/slash_warning_sheet');
	precacheSound('slashmiss');
	precacheSound('slashslash');
	precacheSound('slashwarning');
	
	-- NORMAL
	
	makeLuaSprite('bg', 'stages/sl4sh/marbleBG', -400, -300);
	scaleObject('bg', 2.5, 2,5);
	setScrollFactor('bg', 0.5, 0.5);
	setProperty('bg.antialiasing', false);
	addLuaSprite('bg', false);
	
	makeLuaSprite('templeBG', 'stages/sl4sh/marbleTEMPLE', 700, -100);
	scaleObject('templeBG', 2.5, 2.5);
	setScrollFactor('templeBG', 0.75, 0.75);
	setProperty('templeBG.antialiasing', false);
	addLuaSprite('templeBG', false);
	
	makeLuaSprite('groundBG', 'stages/sl4sh/marbleBGFloor', 0, 500);
	scaleObject('groundBG', 2.5, 2.5);
	setScrollFactor('groundBG', 0.75, 0.75);
	setProperty('groundBG.antialiasing', false);
	addLuaSprite('groundBG', false);
	
	makeLuaSprite('ground', 'stages/sl4sh/marbleBRICKfloor', -1800, -385);
	scaleObject('ground', 3, 3);
	setProperty('ground.antialiasing', false);
	addLuaSprite('ground', false);
	
	makeLuaSprite('lavaNormalGlow', 'stages/sl4sh/lavaNormalGlow', -1800, -385);
	scaleObject('lavaNormalGlow', 3, 3);
	setProperty('lavaNormalGlow.antialiasing', false);
	addLuaSprite('lavaNormalGlow', true);
	
	makeLuaSprite('lavaBG', 'stages/sl4sh/LAVA', -600, 900);
	scaleObject('lavaBG', 3, 3);
	setProperty('lavaBG.antialiasing', false);
	addLuaSprite('lavaBG', true);
	
	makeLuaSprite('lava1', 'stages/sl4sh/LAVA', -600, 900);
	scaleObject('lava1', 3, 3);
	setProperty('lava1.antialiasing', false);
	addLuaSprite('lava1', true);
	
	makeLuaSprite('lava2', 'stages/sl4sh/LAVA', -3090, 900); -- -1430
	scaleObject('lava2', 3, 3);
	setProperty('lava2.antialiasing', false);
	addLuaSprite('lava2', true);
	
	doTweenX('lava1TWEEN', 'lava1', -600 + 2490, 5, 'linear');
	doTweenX('lava2TWEEN', 'lava2', -3090 + 2490, 5, 'linear');
	doTweenY('lavaNormalGlowTWEEN1', 'lavaNormalGlow', -385 + 100, 2, 'linear');
	
	-- POV
	
	makeLuaSprite('cave', 'stages/sl4sh/marbleCaveBG', -400, -400);
	scaleObject('cave', 5, 5);
	setProperty('cave.antialiasing', false);
	addLuaSprite('cave', false);
	
	makeLuaSprite('lavafall1', 'stages/sl4sh/lavaWaterfall', -400, -2260);
	scaleObject('lavafall1', 5, 5);
	setProperty('lavafall1.antialiasing', false);
	addLuaSprite('lavafall1', false);
	
	makeLuaSprite('lavafall2', 'stages/sl4sh/lavaWaterfall', -400, -400);
	scaleObject('lavafall2', 5, 5);
	setProperty('lavafall2.antialiasing', false);
	addLuaSprite('lavafall2', false);
	
	makeLuaSprite('lavaPOVBG', 'stages/sl4sh/LAVA', -600, 1070);
	scaleObject('lavaPOVBG', 3, 3);
	setProperty('lavaPOVBG.antialiasing', false);
	addLuaSprite('lavaPOVBG', false);
	
	makeLuaSprite('lavaPOV1', 'stages/sl4sh/LAVA', -600, 1070);
	scaleObject('lavaPOV1', 3, 3);
	setProperty('lavaPOV1.antialiasing', false);
	addLuaSprite('lavaPOV1', false);
	
	makeLuaSprite('lavaPOV2', 'stages/sl4sh/LAVA', 1890, 1070);
	scaleObject('lavaPOV2', 3, 3);
	setProperty('lavaPOV2.antialiasing', false);
	addLuaSprite('lavaPOV2', false);
	
	makeLuaSprite('lavaBASE', 'stages/sl4sh/lavaWaterfallBASE', -400, -440);
	scaleObject('lavaBASE', 5, 5);
	setProperty('lavaBASE.antialiasing', false);
	addLuaSprite('lavaBASE', false);
	
	makeLuaSprite('lavaPOV3', 'stages/sl4sh/LAVA', -600, 1115);
	scaleObject('lavaPOV3', 3, 3);
	setProperty('lavaPOV3.antialiasing', false);
	addLuaSprite('lavaPOV3', false);
	
	makeLuaSprite('lavaPOV4', 'stages/sl4sh/LAVA', -3090, 1115);
	scaleObject('lavaPOV4', 3, 3);
	setProperty('lavaPOV4.antialiasing', false);
	addLuaSprite('lavaPOV4', false);
	
	makeLuaSprite('lavaPOVGlow', 'stages/sl4sh/lavaPOVGlow', -1800, -385);
	scaleObject('lavaPOVGlow', 3, 3);
	setProperty('lavaPOVGlow.antialiasing', false);
	addLuaSprite('lavaPOVGlow', false);
	
	doTweenY('lavaF1TWEEN', 'lavafall1', -2260 + 1860, 3, 'linear');
	doTweenY('lavaF2TWEEN', 'lavafall2', -400 + 1860, 3, 'linear');
	doTweenX('lavaPOV1TWEEN', 'lavaPOV1', -600 - 2490, 10, 'linear');
	doTweenX('lavaPOV2TWEEN', 'lavaPOV2', 1890 - 2490, 10, 'linear');
	doTweenY('lavaBASE2', 'lavaBASE', -440 - 15, 0.05, 'linear');
	
	makeLuaSprite('vg', 'exe/redVG', 0, 0);
	setProperty('vg.alpha', 0);
	setObjectCamera('vg', 'other');
	addLuaSprite('vg', true);
	
	runTimer('cleanUP', 1);
end

function onTweenCompleted(tag)
	if tag == 'lava1TWEEN' then
		setProperty("lava1.x", -600);
		setProperty("lava2.x", -3090);
		doTweenX('lava1TWEEN', 'lava1', -600 + 2490, 5, 'linear');
		doTweenX('lava2TWEEN', 'lava2', -3090 + 2490, 5, 'linear');
    end
	if tag == 'lavaF1TWEEN' then
		setProperty("lavafall1.y", -2260);
		setProperty("lavafall2.y", -400);
		doTweenY('lavaF1TWEEN', 'lavafall1', -2260 + 1860, 1.5, 'linear');
		doTweenY('lavaF2TWEEN', 'lavafall2', -400 + 1860, 1.5, 'linear');
    end
	if tag == 'lavaPOV1TWEEN' then
		setProperty("lavaPOV1.x", -600);
		setProperty("lavaPOV2.x", 1890);
		doTweenX('lavaPOV1TWEEN', 'lavaPOV1', -600 - 2490, 10, 'linear');
		doTweenX('lavaPOV2TWEEN', 'lavaPOV2', 1890 - 2490, 10, 'linear');
		setProperty("lavaPOV3.x", -600);
		setProperty("lavaPOV4.x", -3090);
		doTweenX('lavaPOV3TWEEN', 'lavaPOV3', -600 + 2490, 10, 'linear');
		doTweenX('lavaPOV4TWEEN', 'lavaPOV4', -3090 + 2490, 10, 'linear');
	end
	if tag == 'lavaNormalGlowTWEEN1' then
		doTweenY('lavaNormalGlowTWEEN2', 'lavaNormalGlow', -385, 2, 'linear');
		doTweenY('lavaPOVGlowTWEEN2', 'lavaPOVGlow', -385, 2, 'linear');
	end
	if tag == 'lavaNormalGlowTWEEN2' then
		doTweenY('lavaNormalGlowTWEEN1', 'lavaNormalGlow', -385 + 100, 2, 'linear');
		doTweenY('lavaPOVGlowTWEEN2', 'lavaPOVGlow', -385 + 200, 2, 'linear');
	end
	if tag == 'lavaBASE1' then
		doTweenY('lavaBASE2', 'lavaBASE', -440 - 15, 0.05, 'linear');
	end
	if tag == 'lavaBASE2' then
		doTweenY('lavaBASE1', 'lavaBASE', -440, 0.05, 'linear');
	end
end

function onEvent(name, value1, value2)
    if name == 'Song Event' then
		if value1 == 'pov' then
			triggerEvent('Change Character', 'dad', 'sl4sh-front');
			--setProperty('boyfriend.alpha', 0);
			setProperty('defaultCamZoom', 0.6);
			setProperty('cave.alpha', 1);
			setProperty('lavaPOVGlow.alpha', 0.25);
			setProperty('lavafall1.alpha', 1);
			setProperty('lavafall2.alpha', 1);
			setProperty('lavaPOV1.alpha', 1);
			setProperty('lavaPOV2.alpha', 1);
			setProperty('lavaPOV3.alpha', 1);
			setProperty('lavaPOV4.alpha', 1);
			setProperty('lavaPOVBG.alpha', 1);
			setProperty('lavaBASE.alpha', 1);
			setProperty('lavaBG.alpha', 0);
			setProperty('lava1.alpha', 0);
			setProperty('lava2.alpha', 0);
			setProperty('lavaNormalGlow.alpha', 0);
			noteTweenAlpha('note0Xmove', 0, 0, 0.0001, 'linear');
			noteTweenAlpha('note1Xmove', 1, 0, 0.0001, 'linear');
			noteTweenAlpha('note2Xmove', 2, 0, 0.0001, 'linear');
			noteTweenAlpha('note3Xmove', 3, 0, 0.0001, 'linear');
			noteTweenX('note4Xmove', 4, defaultPlayerStrumX0 - 320, 0.0001, 'linear');
			noteTweenX('note5Xmove', 5, defaultPlayerStrumX1 - 320, 0.0001, 'linear');
			noteTweenX('note6Xmove', 6, defaultPlayerStrumX2 - 320, 0.0001, 'linear');
			noteTweenX('note7Xmove', 7, defaultPlayerStrumX3 - 320, 0.0001, 'linear');
			pov = true;
		end
		if value1 == 'normal' then
			triggerEvent('Change Character', 'dad', 'sl4sh');
			--setProperty('boyfriend.alpha', 1);
			setProperty('defaultCamZoom', 0.85);
			setProperty('cave.alpha', 0);
			setProperty('lavaPOVGlow.alpha', 0);
			setProperty('lavafall1.alpha', 0);
			setProperty('lavafall2.alpha', 0);
			setProperty('lavaPOV1.alpha', 0);
			setProperty('lavaPOV2.alpha', 0);
			setProperty('lavaPOV3.alpha', 0);
			setProperty('lavaPOV4.alpha', 0);
			setProperty('lavaPOVBG.alpha', 0);
			setProperty('lavaBASE.alpha', 0);
			setProperty('lavaBG.alpha', 1);
			setProperty('lava1.alpha', 1);
			setProperty('lava2.alpha', 1);
			setProperty('lavaNormalGlow.alpha', 1);
			noteTweenAlpha('note0Xmove', 0, 1, 0.0001, 'linear');
			noteTweenAlpha('note1Xmove', 1, 1, 0.0001, 'linear');
			noteTweenAlpha('note2Xmove', 2, 1, 0.0001, 'linear');
			noteTweenAlpha('note3Xmove', 3, 1, 0.0001, 'linear');
			noteTweenX('note4Xmove', 4, defaultPlayerStrumX0, 0.0001, 'linear');
			noteTweenX('note5Xmove', 5, defaultPlayerStrumX1, 0.0001, 'linear');
			noteTweenX('note6Xmove', 6, defaultPlayerStrumX2, 0.0001, 'linear');
			noteTweenX('note7Xmove', 7, defaultPlayerStrumX3, 0.0001, 'linear');
			pov = false;
		end
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'cleanUP' then
		triggerEvent('Song Event', 'normal', '');
		triggerEvent('Set GF Speed', '2', '');
		setScrollFactor('gf', 0.75, 0.75);
		setObjectOrder('boyfriendGroup', getObjectOrder('cave') - 1);
		setObjectOrder('gfGroup', getObjectOrder('groundBG') + 1);
	end
end