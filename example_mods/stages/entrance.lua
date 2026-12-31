function onCreate()
	precacheImage('stage/entrance/bg')
	precacheImage('stage/entrance/idk')
	precacheImage('stage/entrance/clock')
	precacheImage('stage/entrance/floor')
	precacheImage('stage/entrance/over')
	precacheImage('stage/entrance/bg2')
	precacheImage('stage/entrance/idk2')
	precacheImage('stage/entrance/clock2')
	precacheImage('stage/entrance/floor2')
	precacheImage('stage/entrance/over2')
	precacheImage('characters/knuckles/extras/dukelaugh')
	precacheImage('characters/knuckles/extras/dukeanim')
	setObjectOrder('dad', 10)

	makeLuaSprite('bg', 'stage/entrance/bg', -333, -159)
	setScrollFactor('bg', 0.9, 0.9)
	setObjectOrder('bg', 0)
	addLuaSprite('bg', true)

	makeLuaSprite('idk', 'stage/entrance/idk', -339, -218)
	setObjectOrder('idk', 1)
	addLuaSprite('idk', true)
	
	makeLuaSprite('clock', 'stage/entrance/clock', -335, -168)
	setObjectOrder('clock', 2)
	addLuaSprite('clock', true)
	
	makeLuaSprite('floor', 'stage/entrance/floor', -335, -192)
	setObjectOrder('floor', 3)
	addLuaSprite('floor', true)
	
	makeLuaSprite('over', 'stage/entrance/over', -326, -300)
	setObjectOrder('over', 10)
	setScrollFactor('over', 0.9, 0.9)
	addLuaSprite('over', true)

	makeLuaSprite('bg2', 'stage/entrance/scary/bg2', -333, -159)
	setObjectOrder('bg2', 0)
	setProperty('bg2.alpha', 0)
	addLuaSprite('bg2', true)

	makeLuaSprite('idk2', 'stage/entrance/scary/idk2', -339, -218)
	setObjectOrder('idk2', 1)
	setProperty('idk2.alpha', 0)
	addLuaSprite('idk2', true)
	
	makeLuaSprite('clock2', 'stage/entrance/scary/clock2', -335, -168)
	setObjectOrder('clock2', 2)
	setProperty('clock2.alpha', 0)
	addLuaSprite('clock2', true)
	
	makeLuaSprite('floor2', 'stage/entrance/scary/floor2', -335, -192)
	setObjectOrder('floor2', 3)
	setProperty('floor2.alpha', 0)
	addLuaSprite('floor2', true)
	
	makeLuaSprite('over2', 'stage/entrance/scary/over2', -326, -300)
	setObjectOrder('over2', 20)
	setProperty('over2.alpha', 0)
	setScrollFactor('over2', 0.9, 0.9)
	addLuaSprite('over2', true)

	makeAnimatedLuaSprite('laughh', 'characters/knuckles/extras/dukelaugh', 235, 320)
	addAnimationByPrefix('laughh', 'anim', 'laugh', 24, false)
	scaleObject('laughh', 1.54, 1.54)
	setProperty('laughh.alpha', 0)
	addLuaSprite('laughh', true)

	makeAnimatedLuaSprite('serious', 'characters/knuckles/extras/dukeanim', 35, -30)
	addAnimationByPrefix('serious', 'anim', 'MidEvent instance', 24, false)
	scaleObject('serious', 1.54, 1.54)
	setProperty('serious.alpha', 0)
	addLuaSprite('serious', true)
end

function onUpdatePost()
	addLuaScript('lc/breakout/drainlife1')
end

function onStepHit()
	if curStep == 736 then
		doTweenAlpha('hud1', 'camHUD', 0, 1, 'Linear')
	end
	if curStep == 752 then
		setProperty('dad.alpha', 0)
		setProperty('laughh.alpha', 1)
		playAnim('laughh', 'anim', true)
	end
	if curStep == 799 then
		doTweenAlpha('hud1', 'camHUD', 1, 0.01, 'Linear')
		setProperty('dad.alpha', 1)
		setProperty('laughh.alpha', 0)
		addLuaScript('lc/breakout/drainlife2')
		addLuaScript('lc/breakout/bfgainlife')
		removeLuaScript('lc/breakout/drainlife1', true)
		cameraFlash('camHUD', 'FF0000', 1, true)
		removeLuaSprite('bg', true)
		removeLuaSprite('idk', true)
		removeLuaSprite('clock', true)
		removeLuaSprite('floor', true)
		removeLuaSprite('over', true)
		setProperty('bg2.alpha', 1)
		setProperty('idk2.alpha', 1)
		setProperty('clock2.alpha', 1)
		setProperty('floor2.alpha', 1)
		setProperty('over2.alpha', 1)
	end
	if curStep == 1557 then
		setProperty('dad.alpha', 0)
		setProperty('serious.alpha', 1)
		setObjectOrder('serious', 7)
		playAnim('serious', 'anim', true)
	end
	if curStep == 1567 then
		doTweenAlpha('hud1', 'camHUD', 0, 1, 'Linear')
	end
	if curStep == 1744 then
		doTweenAlpha('hud1', 'camHUD', 1, 0.01, 'Linear')
		setProperty('healthBar.alpha', 0)
		setProperty('healthBarBG.alpha', 0)
		setProperty('iconP1.alpha', 0)
		setProperty('iconP2.alpha', 0)
		setProperty('dad.alpha', 1)
		setProperty('serious.alpha', 0)
		removeLuaScript('lc/breakout/drainlife2', true)
		addLuaScript('lc/breakout/drainlife3')
		cameraFlash('camHUD', 'FF0000', 1, true)
	end
end

function noteMiss(membersIndex, direction, noteType, isSustainNote)
	if direction == 0 then
		playAnim('gf', 'sad', true)
	end
	if direction == 1 then
		playAnim('gf', 'sad', true)
	end
	if direction == 2 then
		playAnim('gf', 'sad', true)
	end
	if direction == 3 then
		playAnim('gf', 'sad', true)
	end
end