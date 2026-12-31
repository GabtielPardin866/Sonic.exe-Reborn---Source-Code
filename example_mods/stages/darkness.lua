function onCreate()

	makeLuaSprite('5', 'Faker/sky', -480, -100);
	setScrollFactor('5', 0.45, 0.45);
	scaleObject('5', 1.1, 1.1);

	makeLuaSprite('4', 'Faker/mountains', -480, -100);
	setScrollFactor('4', 0.6, 0.6);
	scaleObject('4', 1.1, 1.1);
	setProperty('4.alpha', 0.5);

	makeLuaSprite('3', 'sad/FLOOR2', -480, -100);
	setScrollFactor('3', 0.8, 0.8);
	scaleObject('3', 1.1, 1.1);

	makeLuaSprite('2', 'sad/FLOOR1', -480, -100);
	setScrollFactor('2', 1, 1);
	scaleObject('2', 1.1, 1.1);

	makeLuaSprite('1', 'sad/frontgrass', -480, -100);
	setScrollFactor('1', 1, 1);
	scaleObject('1', 1.1, 1.1);


	addLuaSprite('5', false);
	addLuaSprite('4', false);
	addLuaSprite('3', false);
	addLuaSprite('2', false);
	addLuaSprite('1', false);

end