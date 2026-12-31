function onCreate()
	precacheImage('stage/soulless/sky')
	precacheImage('stage/soulless/balls')
	precacheImage('stage/soulless/rocks')
	precacheImage('stage/soulless/metal')
	precacheImage('stage/soulless/rocksfront')
	precacheImage('stage/soulless/change/pixelbg')
	precacheImage('stage/soulless/change/stage_running')

	addLuaScript('lc/soulless/drain1')

	makeLuaSprite('sky', 'stage/soulless/sky', -1691, -154)
	setObjectOrder('sky', 0)
	scaleObject('sky', 1.6, 1.6)
	addLuaSprite('sky', false)
	
	makeLuaSprite('balls', 'stage/soulless/balls', -1611, -181)
	setObjectOrder('balls', 1)
	scaleObject('balls', 1.6, 1.6)
	setScrollFactor('balls', 0.9, 0.9)
	addLuaSprite('balls', false)
	
	makeLuaSprite('rocks', 'stage/soulless/rocks', -1510, -63)
	setObjectOrder('rocks', 2)
	scaleObject('rocks', 1.6, 1.6)
	addLuaSprite('rocks', false)
	
	makeLuaSprite('metal', 'stage/soulless/metal', -1557, -210)
	setObjectOrder('metal', 3)
	scaleObject('metal', 1.6, 1.6)
	setScrollFactor('metal', 1.1, 1.1)
	addLuaSprite('metal', false)
	
	makeLuaSprite('rocksfront', 'stage/soulless/rocksfront', -1510, -287)
	setObjectOrder('rocksfront', 4)
	scaleObject('rocksfront', 1.6, 1.6)
	addLuaSprite('rocksfront', false)

	makeLuaSprite('pixelbg', 'stage/soulless/change/pixelbg', -900, -287)
	setObjectOrder('pixelbg', 0)
	setProperty('pixelbg.alpha', 0)
	scaleObject('pixelbg', 4, 4)
	addLuaSprite('pixelbg', false)

	makeAnimatedLuaSprite('bfrun', 'stage/soulless/change/stage_running', -1510, -287)
	addAnimationByPrefix('bfrun', 'anim', 'stage', 24, true)
	setProperty('bfrun.alpha', 0)
	scaleObject('bfrun', 4, 4)
	setObjectOrder('bfrun', 1)
	addLuaSprite('bfrun', false)
end

function onStepHit()
	if curStep == 896 then
		setProperty('iconP1.alpha', 0)
		setProperty('iconP2.alpha', 0)
		setProperty('healthBar.alpha', 0)
		setProperty('healthBarBG.alpha', 0)
		setProperty('scoreTxt.alpha', 0)
		setProperty('cameraSpeed', 100)
		setProperty('defaultCamZoom', 0.68)
		cameraFlash('camHUD', 'ffffff', 1, true)
		setProperty('pixelbg.alpha', 1)
		setProperty('bfrun.alpha', 1)
		setProperty('sky.alpha', 0)
		setProperty('balls.alpha', 0)
		setProperty('rocks.alpha', 0)
		setProperty('metal.alpha', 0)
		setProperty('rocksfront.alpha', 0)
	end
	if curStep == 897 then
		setProperty('cameraSpeed', 1)
	end

	if curStep == 1439 then
		cameraFlash('camHUD', 'ff0000', 1.3, true)
		removeLuaScript('lc/soulless/drain1', true)
	end
	if curStep == 1440 then
		setProperty('iconP1.alpha', 1)
		setProperty('iconP2.alpha', 1)
		setProperty('healthBar.alpha', 1)
		setProperty('healthBarBG.alpha', 1)
		setProperty('scoreTxt.alpha', 1)
		setProperty('cameraSpeed', 100)
		setProperty('defaultCamZoom', 0.5)
		removeLuaSprite('pixelbg', true)
		removeLuaSprite('bfrun', true)
		setProperty('sky.alpha', 1)
		setProperty('balls.alpha', 1)
		setProperty('rocks.alpha', 1)
		setProperty('metal.alpha', 1)
		setProperty('rocksfront.alpha', 1)
		addLuaScript('lc/soulless/drain2')
		addLuaScript('lc/soulless/bfdrain')
	end
	if curStep == 1441 then
		setProperty('cameraSpeed', 1)
	end
end