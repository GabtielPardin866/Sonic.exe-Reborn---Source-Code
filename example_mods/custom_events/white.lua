function onEvent(name, value1, value2)
	if name == 'white' and value1 == 'a' then
		makeLuaSprite('whitebg', '', -500, -300)
		makeGraphic('whitebg',5000,5000,'FF0000')
		addLuaSprite('whitebg', false)
	setProperty('fore.visible', false)
		setProperty('boyfriend.color', 'F3F3F3')
		setProperty('dad.color', 'F3F3F3')
		setProperty('gf.color', 'F3F3F3')
	end
	if name == 'white' and value1 == 'b' then
		removeLuaSprite('whitebg')
	setProperty('fore.visible', true)
		setProperty('boyfriend.color', getColorFromHex('FFFFFF'))
		setProperty('dad.color', getColorFromHex('FFFFFF'))
		setProperty('gf.color', getColorFromHex('FFFFFF'))
	end
	if name == 'white' and value2 == 'c' then
		makeLuaSprite('blackbg', '', -500, -300)
		makeGraphic('blackbg',5000,5000,'0C0C0C')
		addLuaSprite('blackbg', false)
		setProperty('boyfriend.color', 'CC0000')
		setProperty('dad.color', 'CC0000')
		setProperty('gf.color', 'CC0000')
	end
	if name == 'white' and value2 == 'd' then
		removeLuaSprite('blackbg')
		setProperty('boyfriend.color', getColorFromHex('FFFFFF'))
		setProperty('dad.color', getColorFromHex('FFFFFF'))
		setProperty('gf.color', getColorFromHex('FFFFFF'))
	end
end
