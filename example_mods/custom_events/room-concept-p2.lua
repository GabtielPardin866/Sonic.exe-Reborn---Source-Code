function onEvent(name, value1, value2)
	if name == 'room-concept-p2' then
		setProperty('4.visible', false)
		setProperty('3.visible', false)
		setProperty('2.visible', false)
		setProperty('1.visible', false)
		
		makeLuaSprite('7', 'exe/no-room/p2', -480, -100);
		setScrollFactor('7', 1, 1);
		scaleObject('7', 1.1, 1.1);
		
		addLuaSprite('10', false);
		addLuaSprite('9', false);
		addLuaSprite('8', false);
		addLuaSprite('7', false);
		addLuaSprite('6', false);
	end
end