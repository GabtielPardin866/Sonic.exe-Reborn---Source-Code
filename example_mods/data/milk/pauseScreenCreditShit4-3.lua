--Made by Gavman22
--V2.4
local fakePaused = false
local cSelected = false
local rSelected = false
local eSelected = false
local canFakePause = true
local unpausingRn = false
local isGrayscale = false
local canMovePauseMenu = false
local songStarted = false
local jumpscareFrame = 0
local jumpscareLength = 0
local jumpscareTimerActive = false
function onCreate()
	if getPropertyFromClass('PlayState', 'chartingMode') == false then
		precacheSound('pause')
		precacheSound('pauseScrollMenu')
		precacheSound('unpause')
		if shadersEnabled == true then
			initLuaShader('Grayscale')

			makeLuaSprite("grapshad")
			makeGraphic("grapshad", screenWidth, screenHeight)
			setSpriteShader("grapshad", 'Grayscale')
		else
			makeLuaSprite('blackness of black', nil, 0, 0)
			makeGraphic('blackness of black', screenWidth, screenHeight, '000000')
			setProperty('blackness of black.visible', false)
			setProperty('blackness of black.alpha', 0.35)
			setObjectCamera('blackness of black', 'camOther')
			addLuaSprite('blackness of black', true)
		end
		   if not creditsText then
            creditsText = 'Composers : FuryGRTX \n\nArtists : Mattron & BSpace8  \n\nCharters : Bygain & supernova' -------- STUPID BITCH ASS PAUSE CREDITS WHICH I FUCKIN HATE AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
        end
		makeLuaSprite('pauseRight', 'pauseScreen/pauseRight', 800, 0)
		addLuaSprite('pauseRight', true)
		setObjectCamera('pauseRight', 'camOther')
		makeLuaSprite('pauseLeft', 'pauseScreen/pauseLeft', -800, 0)
		addLuaSprite('pauseLeft', true)
		setObjectCamera('pauseLeft', 'camOther')
		makeLuaSprite('fakeTimeBar', '', -1007, 203)
		makeGraphic('fakeTimeBar', 390, 11, 'FF0000')
		addLuaSprite('fakeTimeBar', true)
		setObjectCamera('fakeTimeBar', 'camOther')
		makeLuaSprite('continue', 'pauseScreen/Continue', 800, 0)
		addLuaSprite('continue', true)
		setObjectCamera('continue', 'camOther')
		makeLuaSprite('restart', 'pauseScreen/Restart', 800, 0)
		addLuaSprite('restart', true)
		setObjectCamera('restart', 'camOther')
		makeLuaSprite('exist', 'pauseScreen/Exit', 800, 0)
		addLuaSprite('exist', true)
		setObjectCamera('exist', 'camOther')
		-- Jumpscare sprite
		makeAnimatedLuaSprite('sonicBoo','exe/sonicJUMPSCARE',100,0)
		addAnimationByPrefix('sonicBoo','boo','sonicSPOOK',24,false)
		setProperty('sonicBoo.alpha',0.001)
		setObjectCamera('sonicBoo','other')
		scaleObject('sonicBoo', 1.2, 1.2)
		addLuaSprite('sonicBoo',true)
		setProperty('sonicBoo.visible', false)
		-- We'll set the order dynamically when the jumpscare triggers
		-- Song name text (move further right, fixed width)
        if not songNameText then
            songNameText = songName
        end
        makeLuaText('songNameDisplay', songNameText, 600, -700, 320)
        setTextAlignment('songNameDisplay', 'left')
        setTextSize('songNameDisplay', 24)
        setTextFont('songNameDisplay', 'soundTest.ttf')
        setTextColor('songNameDisplay', '8B0000')
        setObjectCamera('songNameDisplay', 'camOther')
        addLuaText('songNameDisplay', true)
        setProperty('songNameDisplay.visible', false)
        setProperty('songNameDisplay.wordWrap', false)
        -- Credits text (fixed width, does not wrap)
	makeLuaText('pauseCredits', creditsText, 600, -650, 350) -- Increased width from 300 to 600
	setTextAlignment('pauseCredits', 'left')
	setTextSize('pauseCredits', 16)
	setTextFont('pauseCredits', 'soundTest.ttf')
	setObjectCamera('pauseCredits', 'camOther')
	addLuaText('pauseCredits', true)
	setProperty('pauseCredits.visible', false)
	setProperty('pauseCredits.wordWrap', true) -- Enable word wrap
	end
end
function onCreatePost()
	luaDebugMode = false
	if getPropertyFromClass('PlayState', 'chartingMode') == false then
		makeAnimatedLuaSprite('pauseIcon', nil, -800, 140)
		if checkFileExists('images/icons/icon-'..getProperty('boyfriend.healthIcon')..'.png') then
			loadGraphic('pauseIcon', 'icons/icon-'..getProperty('boyfriend.healthIcon'), 150)
		elseif checkFileExists('images/icons/'..getProperty('boyfriend.healthIcon')..'.png') then
			loadGraphic('pauseIcon', 'icons/'..getProperty('boyfriend.healthIcon'), 150)
		else
			loadGraphic('pauseIcon', 'icons/icon-face', 150)
			debugPrint("Couldn't find images/icons/icon-"..getProperty('boyfriend.healthIcon')..'.png or images/icons/'..getProperty('boyfriend.healthIcon')..'.png! Do they exist?')
		end
		addAnimation('pauseIcon', 'uwu', {0, 1}, 0, true)
		setObjectCamera('pauseIcon', 'other')
		addLuaSprite('pauseIcon')
		setObjectOrder('pauseIcon', getObjectOrder('pauseLeft')+1)
		setProperty('pauseIcon.angle', 180)
	end
end
function onSongStart()
	songStarted = true
	canFakePause = true
end
function onUpdatePost()
	if getPropertyFromClass('PlayState', 'chartingMode') == false then
		if keyJustPressed('pause') and fakePaused == false and canFakePause == true and unpausingRn == false then
			openCustomSubstate('pauseMenu', true)
		end
		if getProperty('inCutscene') and not songStarted then
			canFakePause = false
		end
		if inGameOver then
			canFakePause = false
		end
	end
end
function onCustomSubstateCreate(tag)
    if tag == 'pauseMenu' then
        playSound('pause', 1, 'pause')
		doTweenX('pauseRightTween', 'pauseRight', -300, 0.2, 'linear')
		doTweenX('pauseLeftTween', 'pauseLeft', 0, 0.2, 'linear')
		doTweenX('fakeTimeBarTween', 'fakeTimeBar', 207, 0.2, 'linear')
		doTweenX('pauseIconTween7', 'pauseIcon', 65, 1, 'circInOut')
		doTweenAngle('pauseIconTweenAng', 'pauseIcon', 0, 1, 'circInOut')
		doTweenX('cTween', 'continue', -300, 0.2, 'linear')
		doTweenX('rTween', 'restart', -300, 0.2, 'linear')
		doTweenX('eTween', 'exist', -300, 0.2, 'linear')
		toggleGrayscale()
		cSelected = false
		rSelected = false
		eSelected = false
		fakePaused = true
		-- 1/10 chance for jumpscare on pause menu open
		local jumpscareTriggered = false
		if math.random(1,10) == 1 then
			jumpscareTriggered = true
			setProperty('sonicBoo.visible', true)
			setProperty('sonicBoo.alpha',1)
			objectPlayAnimation('sonicBoo','boo',true)
			playSound('datOneSound', 2)
			cameraShake('camGame',0.025,1)
			cameraShake('camHud',0.025,1)
			setObjectOrder('sonicBoo', getObjectOrder('exist')+10)
			-- Setup manual animation
			jumpscareFrame = 0
			jumpscareLength = getProperty('sonicBoo.animation.curAnim.frames.length')
			jumpscareTimerActive = true
			runTimer('jumpscareFrameTimer', 1/24, jumpscareLength)
		else
			jumpscareTriggered = false
		end
		-- Fallback: ensure menu is responsive
		runTimer('forceCanMovePauseMenu', 0.25)
		setProperty('songNameDisplay.visible', true)
		setTextString('songNameDisplay', songName)
		setProperty('songNameDisplay.x', -700)
		setProperty('songNameDisplay.visible', true)
		doTweenX('songNameIn', 'songNameDisplay', 100, 0.5, 'circInOut')
		setTextString('pauseCredits', creditsText)
	setTextWidth('pauseCredits', 600) -- Match new width
		setProperty('pauseCredits.x', -650)
		setProperty('pauseCredits.visible', true)
		setProperty('pauseCredits.wordWrap', false)
		doTweenX('pauseCreditsIn', 'pauseCredits', 100, 0.5, 'circInOut')
		-- No slide-in for credits, just appear on the right
	end
end

function onSoundFinished(tag)
end

function onUpdate()
    -- Keep jumpscare above all pause menu assets if active
    if jumpscareTriggered and getProperty('sonicBoo.visible') then
        setObjectOrder('sonicBoo', getObjectOrder('exist')+10)
    end
end

function onCustomSubstateUpdate(tag)
	if tag == 'pauseMenu' then
		if keyJustPressed('accept') and fakePaused == true and canFakePause == true and unpausingRn == false and canMovePauseMenu == true then
			plsHelp()
		end
		if cSelected == false then
			setProperty('continue.y', 0)
		end
		if cSelected == true then
			doTweenY('cTweenY', 'continue', -15, 0.07, 'circInOut')
		end
		if rSelected == false then
			setProperty('restart.y', 0)
		end
		if rSelected == true then
			doTweenY('rTweenY', 'restart', -15, 0.07, 'circInOut')
		end
		if eSelected == false then
			setProperty('exist.y', 0)
		end
		if eSelected == true then
			doTweenY('eTweenY', 'exist', -15, 0.07, 'circInOut')
		end
		scaleObject('fakeTimeBar', 1 * getProperty("songPercent"), 1)
		setProperty('pauseIcon.animation.curAnim.curFrame', getProperty('iconP1.animation.curAnim.curFrame'))
		if getProperty('pauseIcon.animation.curAnim.curFrame') > 1 then
			if getProperty('healthBar.percent') < 20 then
				setProperty('pauseIcon.animation.curAnim.curFrame', 1)
			else
				setProperty('pauseIcon.animation.curAnim.curFrame', 0)
			end
		end
		if jumpscareTriggered and getProperty('sonicBoo.visible') then
			-- Manually advance the animation frame
			setProperty('sonicBoo.animation.curAnim.curFrame', getProperty('sonicBoo.animation.curAnim.curFrame') + 1)
			-- If finished, hide the sprite
			if getProperty('sonicBoo.animation.curAnim.finished') then
				setProperty('sonicBoo.visible', false)
				setProperty('sonicBoo.alpha',0.001)
				jumpscareTriggered = false
			end
		end
		damnIWannaDie()
	end
end
function damnIWannaDie()
	if keyJustPressed('down') and fakePaused == true and canMovePauseMenu == true then
		if cSelected == true then
			cSelected = false
			rSelected = true
			playSound('pauseScrollMenu', 1, 'pausescroll')
		elseif rSelected == true then
			rSelected = false
			eSelected = true
			playSound('pauseScrollMenu', 1, 'pausescroll')
		elseif eSelected == true then
			eSelected = false
			cSelected = true
			playSound('pauseScrollMenu', 1, 'pausescroll')
		end
	elseif keyJustPressed('up') and fakePaused == true and canMovePauseMenu == true then
		if cSelected == true then
			cSelected = false
			eSelected = true
			playSound('pauseScrollMenu', 1, 'pausescroll')
		elseif rSelected == true then
			rSelected = false
			cSelected = true
			playSound('pauseScrollMenu', 1, 'pausescroll')
		elseif eSelected == true then
			eSelected = false
		 rSelected = true
			playSound('pauseScrollMenu', 1, 'pausescroll')
		end
	end
end
function plsHelp()
    if cSelected == true then
        doTweenX('songNameOut', 'songNameDisplay', -600, 0.5, 'circInOut')
        doTweenX('pauseCreditsOut', 'pauseCredits', -600, 0.5, 'circInOut')
		cancelTween('pauseIconTween7')
		cancelTween('pauseIconTweenAng')
		playSound('unpause', 1, 'unpause')
		doTweenX('pauseRightTween2', 'pauseRight', 800, 0.2, 'linear')
		doTweenX('pauseLeftTween2', 'pauseLeft', -800, 0.2, 'linear')
		doTweenX('fakeTimeBarTween2', 'fakeTimeBar', -800, 0.2, 'linear')
		doTweenX('cTween2', 'continue', 800, 0.2, 'linear')
		doTweenX('rTween', 'restart', 800, 0.2, 'linear')
		doTweenX('eTween', 'exist', 800, 0.2, 'linear')
		doTweenX('pauseIconTween', 'pauseIcon', -800, 1, 'circInOut')
		doTweenAngle('pauseIconTweenAng', 'pauseIcon', 180, 1, 'circInOut')
		cSelected = false
		rSelected = false
		eSelected = false
	elseif rSelected == true then
		setProperty('pauseCredits.visible', false)
		setProperty('songNameDisplay.visible', false)
		playSound('unpause', 1, 'unpause')
		restartSong(true)
		closeCustomSubstate()
	elseif eSelected == true then
		setProperty('pauseCredits.visible', false)
		setProperty('songNameDisplay.visible', false)
		playSound('unpause', 1, 'unpause')
		exitSong(true)
		closeCustomSubstate()
	end
end
function onPause()
	if getPropertyFromClass('PlayState', 'chartingMode') == false then
		return Function_Stop
	else
		return Function_Continue
	end
end
function onTweenCompleted(tag)
	if tag == 'pauseIconTween' then
		setProperty('pauseCredits.visible', false)
		setProperty('songNameDisplay.visible', false)
		unpausingRn = false
		fakePaused = false
		toggleGrayscale()
		canMovePauseMenu = false
		closeCustomSubstate()
		setProperty('pauseCredits.visible', false)
	end
	if tag == 'pauseCreditsOut' then
        setProperty('pauseCredits.visible', false)
    end
    if tag == 'songNameOut' then
        setProperty('songNameDisplay.visible', false)
    end
	if tag == 'cTween' then
		canMovePauseMenu = true
		cSelected = true
	end
end
function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'startDialogue' then
		canFakePause = false
	end
	if tag == 'jumpscareFrameTimer' and jumpscareTimerActive then
        jumpscareFrame = jumpscareFrame + 1
        setProperty('sonicBoo.animation.curAnim.curFrame', jumpscareFrame)
        if jumpscareFrame >= jumpscareLength - 1 then
            setProperty('sonicBoo.visible', false)
            setProperty('sonicBoo.alpha',0.001)
            jumpscareTriggered = false
            jumpscareTimerActive = false
        end
    elseif tag == 'forceCanMovePauseMenu' then
        canMovePauseMenu = true
    end
end
function toggleGrayscale()
	if shadersEnabled == false then
		if isGrayscale == false then
			addHaxeLibrary("ShaderFilter", "openfl.filters")
			runHaxeCode([[
				var game = PlayState.instance;
				game.camGame.setFilters([new ShaderFilter(game.getLuaObject("grapshad").shader)]);
				game.camHUD.setFilters([new ShaderFilter(game.getLuaObject("grapshad").shader)]);
			]])  
			isGrayscale = true
		else
			addHaxeLibrary("ShaderFilter", "openfl.filters")
			runHaxeCode([[
				var game = PlayState.instance;
				game.camGame.setFilters([]);
				game.camHUD.setFilters([]);
			]])  
			isGrayscale = false
		end
	end
end
function onGameOverStart()
	closeCustomSubstate()
end

-- To edit the credits, just change the value of creditsText at the top of the script:
-- creditsText = 'Composers :\nArtists :\nCharters :\nYourNameHere'