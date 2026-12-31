-- Bloody Xmas: snowy forest (images/bloodyxmas/bg.png). The snow is in data/bloody-xmas/Snowfall.lua
local BG_X, BG_Y, BG_SCALE = -548, -290, 2
local FG_X, FG_Y, FG_SCALE = -780, -60, 0.32

function onCreate()
	makeLuaSprite('xmasBG', 'bloodyxmas/bg', BG_X, BG_Y)
	scaleObject('xmasBG', BG_SCALE, BG_SCALE)
	setScrollFactor('xmasBG', 0.95, 0.95)
	addLuaSprite('xmasBG', false)

	-- Sonic standing in the foreground, close to the camera
	makeLuaSprite('xmasFG', 'bloodyxmas/fg', FG_X, FG_Y)
	scaleObject('xmasFG', FG_SCALE, FG_SCALE)
	setScrollFactor('xmasFG', 1.3, 1.1)
	addLuaSprite('xmasFG', true)

	-- dark red night tint over everything
	makeLuaSprite('xmasTint', '', -800, -600)
	makeGraphic('xmasTint', 3600, 2600, '3A0010')
	setProperty('xmasTint.alpha', 0.18)
	setBlendMode('xmasTint', 'multiply')
	addLuaSprite('xmasTint', true)
end
