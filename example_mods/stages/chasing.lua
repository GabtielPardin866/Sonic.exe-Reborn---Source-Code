function onCreate()

	makeLuaSprite('4', 'happy/SKY', -480, -100);
	setScrollFactor('4', 0.45, 0.45);
	scaleObject('4', 1.1, 1.1);

	makeLuaSprite('3', 'happy/FLOOR2', -480, -100);
	setScrollFactor('3', 0.8, 0.8);
	scaleObject('3', 1.1, 1.1);

	makeLuaSprite('2', 'happy/FLOOR1', -480, -100);
	setScrollFactor('2', 1, 1);
	scaleObject('2', 1.1, 1.1);

	makeLuaSprite('1', 'happy/frontgrass', -480, -100);
	setScrollFactor('1', 1, 1);
	scaleObject('1', 1.1, 1.1);

	addLuaSprite('4', false);
	addLuaSprite('3', false);
	addLuaSprite('2', false);
	addLuaSprite('1', false);

end