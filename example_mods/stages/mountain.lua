function onCreate()
	makeLuaSprite('cloud1', 'GreenMountain/cloud1', -400, 0)
	addLuaSprite('cloud1', false)
	setProperty('cloud1.antialiasing', false)
	setScrollFactor('cloud1', 0.2, 0.2)
	scaleObject('cloud1', 1.5, 1.5)

	makeLuaSprite('cloud2', 'GreenMountain/cloud2', -400, 0)
	addLuaSprite('cloud2', false)
	setProperty('cloud2.antialiasing', false)
	setScrollFactor('cloud2', 0.15, 0.15)
	scaleObject('cloud2', 1.5, 1.5)

	makeLuaSprite('cloud3', 'GreenMountain/cloud3', -400, 0)
	addLuaSprite('cloud3', false)
	setProperty('cloud3.antialiasing', false)
	setScrollFactor('cloud3', 0.1, 0.1)
	scaleObject('cloud3', 1.5, 1.5)

	makeLuaSprite('sky', 'GreenMountain/sea', -300, 0)
	addLuaSprite('sky', false)
	setProperty('sky.antialiasing', false)
	setScrollFactor('sky', 0.2, 0.2)
	scaleObject('sky', 1.5, 1.5)

	makeLuaSprite('skybox', 'GreenMountain/sky', -300, 0)
	addLuaSprite('skybox', false)
	setProperty('skybox.antialiasing', false)
	setScrollFactor('skybox', 0.2, 0.2)
	scaleObject('skybox', 1.5, 1.5)

	makeLuaSprite('floor', 'GreenMountain/floor', -700, -300)
	addLuaSprite('floor', false)
	setProperty('floor.antialiasing', false)
	scaleObject('floor', 2.3, 2.3)
end

function onUpdate(elapsed)
	setProperty('cloud1.x', getProperty('cloud1.x') + -14 * elapsed)
	setProperty('cloud2.x', getProperty('cloud2.x') + -9 * elapsed)
	setProperty('cloud3.x', getProperty('cloud3.x') + -5 * elapsed)
end