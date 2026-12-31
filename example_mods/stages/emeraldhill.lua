function onCreate()
	-- background shit

	makeLuaSprite('EHbg', 'EHbg', -1000, -1000)
	scaleObject('EHbg', 8, 8)
	setLuaSpriteScrollFactor('EHbg', 0.5, 0.5);

	makeLuaSprite('EHGround', 'EHGround', -1500, -1000)
	scaleObject('EHGround', 8, 8)

	makeAnimatedLuaSprite('flower', 'flower', -484, 566)
	addAnimationByPrefix('flower', 'flowerloop', 'flowerloop', 4.5, true)
	objectPlayAnimation('flower', 'flowerloop', true)
	
	addLuaSprite('flower', true)
	setProperty('flower.antialiasing',false)

	addLuaSprite('EHbg', false)
	setProperty('EHbg.antialiasing',false)

	addLuaSprite('EHGround', false)
	setProperty('EHGround.antialiasing',false)

end

function onCreatePost()

	setProperty('gf.visible',false)
end