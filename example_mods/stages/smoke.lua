function onCreate()
	setProperty('skipCountdown', true);
	shaders = {'scroll'}
	
	makeLuaSprite('fog', 'smoke/fog', -120, 100);
	scaleObject('fog', 1.7, 1.5);
	addLuaSprite('fog');
	setSpriteShader('fog', 'scroll')
	setShaderFloat('fog', 'xSpeed', 0.7);
	
	makeLuaSprite('clouds', 'smoke/clouds', -120, 100);
	addLuaSprite('clouds');
    setBlendMode('clouds', 'multiply');
	setSpriteShader('clouds', 'scroll')
	setShaderFloat('clouds', 'xSpeed', 0.7);
	--setProperty('clouds.alpha', 0)
	
	makeLuaSprite('build', 'smoke/buildin', -220, -140);
	addLuaSprite('build');
	setProperty('build.color', getColorFromHex('ACACAC'))
	setSpriteShader('build', 'scroll')
	setShaderFloat('build', 'xSpeed', 1);
	
	makeLuaSprite('build2', 'smoke/buildin2', -220, 50);
	addLuaSprite('build2');
	setSpriteShader('build2', 'scroll')
	setShaderFloat('build2', 'xSpeed', 2.2);
	
	makeLuaSprite('floor', 'smoke/floor', -120, 40);
	addLuaSprite('floor');
	setSpriteShader('floor', 'scroll')
	setShaderFloat('floor', 'xSpeed', 4);
	
	makeLuaSprite('uh', 'smoke/stare', -120, -900);
	addLuaSprite('uh');
	setSpriteShader('uh', 'scroll')
	setShaderFloat('uh', 'xSpeed', 4);	
	setProperty('uh.alpha', 0);
	
	makeAnimatedLuaSprite('legs', 'characters/legs', 1500, 770);
	addAnimationByPrefix('legs', 'idle', 'run', 40, true);
	scaleObject('legs', 2, 2);
	addLuaSprite('legs');
	--setProperty('legs.alpha', 0);
	
	makeAnimatedLuaSprite('clone1', 'characters/scrimbo-run-reanimated', 600, 540);
	addAnimationByPrefix('clone1', 'idle', 'idle', 24, true);
	scaleObject('clone1', 0.6, 0.6);
	addLuaSprite('clone1');
	setProperty('clone1.color', getColorFromHex('A36161'))
	setProperty('clone1.alpha', 0);
	----------------for clone 1 dad-----------
	--setCharacterX('dad', 1050);
	--setCharacterY('dad', 920);
	------------------------------------------
	makeAnimatedLuaSprite('clone2', 'characters/scrimbo-run-reanimated', 1000, 100);
	addAnimationByPrefix('clone2', 'idle', 'idle', 24, true);
	scaleObject('clone2', 0.6, 0.6);
	addLuaSprite('clone2');
	setProperty('clone2.color', getColorFromHex('A36161'))
	setProperty('clone2.alpha', 0);
	----------------for clone2 dad------------
	--setCharacterX('dad', 1450);
	--setCharacterY('dad', 450);
	------------------------------------------
	makeAnimatedLuaSprite('clone3', 'characters/scrimbo-run-reanimated', 2600, 540);
	addAnimationByPrefix('clone3', 'idle', 'idle', 24, true);
	scaleObject('clone3', 0.6, 0.6);
	addLuaSprite('clone3');
	setPropertyLuaSprite('clone3', 'flipX', true);
	setProperty('clone3.color', getColorFromHex('A36161'))
	setProperty('clone3.alpha', 0);
	----------------for clone3 dad-------------
	--setCharacterX('dad', 2700);
	--setCharacterY('dad', 450);
	-------------------------------------------
	makeAnimatedLuaSprite('clone4', 'characters/scrimbo-run-reanimated', 2250, 100);
	addAnimationByPrefix('clone4', 'idle', 'idle', 24, true);
	scaleObject('clone4', 0.6, 0.6);
	addLuaSprite('clone4');
	setPropertyLuaSprite('clone4', 'flipX', true);
	setProperty('clone4.color', getColorFromHex('A36161'))
	setProperty('clone4.alpha', 0);
	---------------for clone4 dad--------------
	--setCharacterX('dad', 2900);
	--setCharacterY('dad', 920);
	-------------------------------------------
	makeLuaSprite('black', 'black', -0, 0)
	addLuaSprite('black', true)
	setObjectCamera('black', 'other');
	
	makeLuaSprite('overlay', 'naive/overlay1', 0, 0);
	scaleObject('overlay', 0.9, 0.8);
	addLuaSprite('overlay', true);
	setObjectCamera('overlay', 'other');
	setProperty('overlay.alpha', 0);
	
	setProperty('gfGroup.alpha', 0);
end

function onCreatePost()
	setProperty('iconP1.y', getProperty('iconP1.y') + 20);
	--setProperty('boyfriend.x', 2000);
	move = true
	
	setProperty('healthBar.alpha', 0);
	setProperty('iconP1.alpha', 0);
	setProperty('iconP2.alpha', 0);
	setProperty('scoreTxt.alpha', 0);
	setProperty("timeTxt.visible", false);
	setProperty("timeBar.visible", false)
	setProperty("timeBarBG.visible", false)
	
        noteTweenAlpha('dad8', 0, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad9', 1, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad10', 2, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad11', 3, 0, 0.01, 'expoOut')
		noteTweenAlpha('bf4', 4, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf5', 5, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf6', 6, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf7', 7, 0, 0.01, 'expoOut')
end

function onUpdatePost(elapsed)
    setProperty('iconP1.x', 820)
    setProperty('iconP2.x', 300)
	setProperty('legs.x', getProperty('boyfriend.x') - 490)
	
	if move then
	setProperty('dad.x', getProperty('dad.x') + 0.9 * math.sin(curDecBeat / 6 * math.pi) * elapsed * 150)
	end
end

function goodNoteHit(index, noteData, noteType, sustain)
	scaleObject('iconP1', 1.2, 1.2)
end

function opponentNoteHit(index, noteData, noteType, sustain)
	scaleObject('iconP2', 1.2, 1.2);
	if event then
	getRandomInt(1,4)	
     if not sustain then
	 	if getRandomInt(1,4) == 1 then
		setCharacterX('dad', 1050);
		setCharacterY('dad', 920);
		setProperty('dad.flipX', false)
		setProperty('clone1.alpha', 0);
		setProperty('clone2.alpha', 1);
		setProperty('clone3.alpha', 1);
		setProperty('clone4.alpha', 1);
		end
	 	if getRandomInt(1,4) == 2 then
		setCharacterX('dad', 1450);
		setCharacterY('dad', 450);
		setProperty('dad.flipX', false)
		setProperty('clone1.alpha', 1);
		setProperty('clone2.alpha', 0);
		setProperty('clone3.alpha', 1);
		setProperty('clone4.alpha', 1);
		end
	 	if getRandomInt(1,4) == 3 then
		setCharacterX('dad', 2700);
		setCharacterY('dad', 450);
		setProperty('clone1.alpha', 1);
		setProperty('clone2.alpha', 1);
		setProperty('clone3.alpha', 1);
		setProperty('clone4.alpha', 0);
		setProperty('dad.flipX', true)
		end
	 	if getRandomInt(1,4) == 4 then
		setCharacterX('dad', 3050);
		setCharacterY('dad', 910);
		setProperty('clone1.alpha', 1);
		setProperty('clone2.alpha', 1);
		setProperty('clone3.alpha', 0);
		setProperty('clone4.alpha', 1);
		setProperty('dad.flipX', true)
		end
	 end
	end
end

function onUpdate()
	setShaderFloat("fog", "iTime", os.clock())
	setShaderFloat("clouds", "iTime", os.clock())
	setShaderFloat("build", "iTime", os.clock())
	setShaderFloat("floor", "iTime", os.clock())
end

function onMoveCamera(focus)
	if focus == 'boyfriend' then
	setProperty('camFollow.x', 2100)
	setProperty('camFollow.y', 900)
	else
	setProperty('camFollow.x', 1500)
	setProperty('camFollow.y', 900)
	end
end

function onStepHit()
	if curStep == 16 then
	setProperty('black.alpha', 0);
	end
	if curStep == 1 then
	doTweenX('move', 'boyfriend', 2000, 6, 'backOut');
	end
	if curStep == 267 then
	doTweenX('move', 'dad', 650, 2, 'backOut');
	end
	if curStep == 288 then
	doTweenAlpha('appear', 'healthBar', 1, 1, 'expoOut');
	doTweenAlpha('appear2', 'iconP1', 1, 1, 'expoOut');
	doTweenAlpha('appear3', 'iconP2', 1, 1, 'expoOut');
	doTweenAlpha('appear4', 'scoreTxt', 1, 1, 'expoOut');
	
		noteTweenAlpha('bf4', 4, 1, 1, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 1, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 1, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 1, 'expoOut')	
        noteTweenAlpha('dad8', 0, 1, 1, 'expoOut')
        noteTweenAlpha('dad9', 1, 1, 1, 'expoOut')
        noteTweenAlpha('dad10', 2, 1, 1, 'expoOut')
        noteTweenAlpha('dad11', 3, 1, 1, 'expoOut')
	end
	if curStep ==985 then
	setProperty('black.alpha', 1);	
	setProperty('healthBar.alpha', 1);
	setProperty('iconP1.alpha', 1);
	setProperty('iconP2.alpha', 1);
	setProperty('scoreTxt.alpha', 1)
	
		noteTweenAlpha('bf4', 4, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 0.01, 'expoOut')	
        noteTweenAlpha('dad8', 0, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad9', 1, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad10', 2, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad11', 3, 1, 0.01, 'expoOut')
	end
	if curStep == 992 then
	setProperty('black.alpha', 0);		
	end
	if curStep == 1024 then
	setProperty('black.alpha', 1);	
	end
	if curStep == 1028 then
	setProperty('run.alpha', 1);	
	setProperty('legs.alpha', 1);
	
	setProperty('camHUD.alpha', 1);
	setProperty('healthBar.alpha', 0);
	setProperty('iconP1.alpha', 0);
	setProperty('iconP2.alpha', 0);
	setProperty('scoreTxt.alpha', 0)
	
        noteTweenX('bf', 4, 412, 0.01, 'expoOut')
        noteTweenX('bf1', 5, 524, 0.01, 'expoOut')
        noteTweenX('bf2', 6, 636, 0.01, 'expoOut')
        noteTweenX('bf3', 7, 748, 0.01, 'expoOut')
        noteTweenAlpha('dad8', 0, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad9', 1, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad10', 2, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad11', 3, 0, 0.01, 'expoOut')
		noteTweenAlpha('bf4', 4, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf5', 5, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf6', 6, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf7', 7, 0, 0.01, 'expoOut')
	end
	if curStep == 1040 then
	setProperty('black.alpha', 0);	
	end
	if curStep == 1056 then
	event = true
	move = false
	setCharacterX('dad', 1050);
	setCharacterY('dad', 920);
	setProperty('clone2.alpha', 1);
	setProperty('clone3.alpha', 1);
    setProperty('clone4.alpha', 1);
	end
	if curStep == 1120 then
		noteTweenAlpha('bf4', 4, 1, 0.6, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 0.6, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 0.6, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 0.6, 'expoOut')	
	end
	if curStep == 1184 then
		noteTweenAlpha('bf4', 4, 0.4, 1, 'expoOut')
        noteTweenAlpha('bf5', 5, 0.4, 1, 'expoOut')
        noteTweenAlpha('bf6', 6, 0.4, 1, 'expoOut')
        noteTweenAlpha('bf7', 7, 0.4, 1, 'expoOut')	
	end
	if curStep == 1240 then
		noteTweenAlpha('bf4', 4, 1, 0.6, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 0.6, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 0.6, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 0.6, 'expoOut')	
	end
	if curStep == 1312 then
	setProperty('black.alpha', 1);	
	end
	if curStep == 1318 then
	event = false
	move = true
		setCharacterX('dad', 1100);
		setCharacterY('dad', 760);
		setProperty('dad.flipX', false)
		setProperty('clone1.alpha', 0);
		setProperty('clone2.alpha', 0);
		setProperty('clone3.alpha', 0);
		setProperty('clone4.alpha', 0);	
		
	setProperty('healthBar.alpha', 1);
	setProperty('iconP1.alpha', 1);
	setProperty('iconP2.alpha', 1);
	setProperty('scoreTxt.alpha', 1)
	
		noteTweenAlpha('bf4', 4, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 0.01, 'expoOut')	
        noteTweenAlpha('dad8', 0, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad9', 1, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad10', 2, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad11', 3, 1, 0.01, 'expoOut')
        noteTweenX('bf', 4, 732, 0.01, 'expoOut')
        noteTweenX('bf1', 5, 844, 0.01, 'expoOut')
        noteTweenX('bf2', 6, 956, 0.01, 'expoOut')
        noteTweenX('bf3', 7, 1068, 0.01, 'expoOut')
	end
	if curStep == 1325 then
	setProperty('black.alpha', 0);	
	end
	if curStep == 1536 then
	doTweenAlpha('quick', 'black', 0.8, 2, 'expoOut');
	end
	if curStep == 1548 then
	doTweenAlpha('quick', 'black', 0, 0.4, 'backIn');
	end
	if curStep == 1574 then
	doTweenAlpha('gone', 'black', 1, 1.5, 'expoOut');
	end
	if curStep == 1590 then
	setProperty('uh.alpha', 1);
	setProperty('overlay.alpha', 1);	
	setProperty('healthBar.alpha', 0);
	setProperty('iconP1.alpha', 0);
	setProperty('iconP2.alpha', 0);
	setProperty('scoreTxt.alpha', 0)
	setProperty('dad.alpha', 0);

	end
	if curStep == 1600 then
	doTweenAlpha('appear', 'black', 0, 1.5, 'expoOut');
	end
	if curStep == 1864 then
	doTweenAlpha('gone', 'black', 1, 1.5, 'expoOut');	
	end
	if curStep == 1880 then
	setProperty('overlay.alpha', 0);	
	setProperty('healthBar.alpha', 1);
	setProperty('iconP1.alpha', 1);
	setProperty('iconP2.alpha', 1);
	setProperty('scoreTxt.alpha', 1)
	setProperty('dad.alpha', 1);	
	setProperty('uh.alpha', 0);
	end
	if curStep == 1881 then
	doTweenAlpha('appear', 'black', 0, 1.5, 'expoOut');	
	end
	if curStep == 2519 then
	doTweenAlpha('gone', 'black', 1, 0.3, 'linear');
	end
	if curStep == 2524 then
	setProperty('black.alpha', 0);
	
	setProperty('healthBar.alpha', 0);
	setProperty('iconP1.alpha', 0);
	setProperty('iconP2.alpha', 0);
	setProperty('scoreTxt.alpha', 0)
		noteTweenAlpha('bf4', 4, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf5', 5, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf6', 6, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf7', 7, 0, 0.01, 'expoOut')	
        noteTweenAlpha('dad8', 0, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad9', 1, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad10', 2, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad11', 3, 0, 0.01, 'expoOut')
	end
	if curStep == 2529 then
	setProperty('black.alpha', 0);
	end
	if curStep == 2536 then
	setProperty('black.alpha', 1);
	end
	if curStep == 2544 then
	setProperty('black.alpha', 0);
	end
	if curStep == 2552 then
	setProperty('black.alpha', 1);
	end
	if curStep == 2560 then
	setProperty('black.alpha', 0);
	end
	if curStep == 2568 then
	setProperty('black.alpha', 1);
	end
	if curStep == 2576 then
	setProperty('black.alpha', 0);
	
	setProperty('healthBar.alpha', 1);
	setProperty('iconP1.alpha', 1);
	setProperty('iconP2.alpha', 1);
	setProperty('scoreTxt.alpha', 1)
		noteTweenAlpha('bf4', 4, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 0.01, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 0.01, 'expoOut')	
        noteTweenAlpha('dad8', 0, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad9', 1, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad10', 2, 1, 0.01, 'expoOut')
        noteTweenAlpha('dad11', 3, 1, 0.01, 'expoOut')
	end
	if curStep == 2624 then
	setProperty('black.alpha', 1);
	end
	if curStep == 2630 then
	event = true
	move = false
	camera = false
	setCharacterX('dad', 1050);
	setCharacterY('dad', 920);
	setProperty('dad.flipX', false)
	setProperty('clone2.alpha', 1);
	setProperty('clone3.alpha', 1);
    setProperty('clone4.alpha', 1);
	
	setProperty('camHUD.alpha', 1);
	setProperty('healthBar.alpha', 0);
	setProperty('iconP1.alpha', 0);
	setProperty('iconP2.alpha', 0);
	setProperty('scoreTxt.alpha', 0)
	
        noteTweenX('bf', 4, 412, 0.01, 'expoOut')
        noteTweenX('bf1', 5, 524, 0.01, 'expoOut')
        noteTweenX('bf2', 6, 636, 0.01, 'expoOut')
        noteTweenX('bf3', 7, 748, 0.01, 'expoOut')
		noteTweenAlpha('bf4', 4, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf5', 5, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf6', 6, 0, 0.01, 'expoOut')
        noteTweenAlpha('bf7', 7, 0, 0.01, 'expoOut')	
        noteTweenAlpha('dad8', 0, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad9', 1, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad10', 2, 0, 0.01, 'expoOut')
        noteTweenAlpha('dad11', 3, 0, 0.01, 'expoOut')
	end
	if curStep == 2645 then
	setProperty('black.alpha', 0);
	end
	if curStep == 2720 then
		noteTweenAlpha('bf4', 4, 1, 0.4, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 0.4, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 0.4, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 0.4, 'expoOut')		
	end
	if curStep == 2784 then
		noteTweenAlpha('bf4', 4, 0.4, 0.4, 'expoOut')
        noteTweenAlpha('bf5', 5, 0.4, 0.4, 'expoOut')
        noteTweenAlpha('bf6', 6, 0.4, 0.4, 'expoOut')
        noteTweenAlpha('bf7', 7, 0.4, 0.4, 'expoOut')		
	end
	if curStep == 2840 then
		noteTweenAlpha('bf4', 4, 1, 0.4, 'expoOut')
        noteTweenAlpha('bf5', 5, 1, 0.4, 'expoOut')
        noteTweenAlpha('bf6', 6, 1, 0.4, 'expoOut')
        noteTweenAlpha('bf7', 7, 1, 0.4, 'expoOut')		
	end
	if curStep == 2848 then
	setProperty('dad.flipX', false)
	doTweenX('movex', 'dadGroup', -300, 7, 'expoOut');
	doTweenY('movey', 'dadGroup', 880, 4, 'expoOut');
	
	doTweenAlpha('gone', 'clone1', 0, 1.5, 'expoOut');
	doTweenAlpha('gone2', 'clone2', 0, 1.5, 'expoOut');
	doTweenAlpha('gone3', 'clone3', 0, 1.5, 'expoOut');
	doTweenAlpha('gone4', 'clone4', 0, 1.5, 'expoOut');
	end
	if curStep == 2910 then
		noteTweenAlpha('bf4', 4, 0, 0.4, 'expoOut')
        noteTweenAlpha('bf5', 5, 0, 0.4, 'expoOut')
        noteTweenAlpha('bf6', 6, 0, 0.4, 'expoOut')
        noteTweenAlpha('bf7', 7, 0, 0.4, 'expoOut')		
	end
	if curStep == 2910 then
	doTweenAlpha('gone', 'camHUD', 0, 2, 'expoOut');
	event = false
	end
	if curStep == 2925 then
	doTweenX('movex', 'dad', 1600, 1.5, 'expoOut');	
	end
	if curStep == 2928 then
	setProperty('black.alpha', 1);
	end
end









