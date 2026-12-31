function onEvent(name, value1, value2)
	if name == 'change chasing bg' then
		setProperty('4.visible', false)
		setProperty('3.visible', false)
		setProperty('2.visible', false)
		setProperty('1.visible', false)
		
		makeLuaSprite('10', 'Faker/sky', -480, -100);
		setScrollFactor('10', 0.45, 0.45);
		scaleObject('10', 1.1, 1.1);
		
		makeLuaSprite('9', 'Faker/mountains', -480, -100);
		setScrollFactor('9', 0.6, 0.6);
		scaleObject('9', 1.1, 1.1);
		
		makeLuaSprite('8', 'sad/FLOOR2', -480, -100);
		setScrollFactor('8', 0.8, 0.8);
		scaleObject('8', 1.1, 1.1);
		
		makeLuaSprite('7', 'sad/FLOOR1', -480, -100);
		setScrollFactor('7', 1, 1);
		scaleObject('7', 1.1, 1.1);
		
		makeLuaSprite('6', 'sad/frontgrass', -480, -100);
		setScrollFactor('6', 1, 1);
		scaleObject('6', 1.1, 1.1);
		
		
		addLuaSprite('10', false);
		addLuaSprite('9', false);
		addLuaSprite('8', false);
		addLuaSprite('7', false);
		addLuaSprite('6', false);
	end
end