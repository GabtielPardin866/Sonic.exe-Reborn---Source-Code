function onCreate()

	makeLuaSprite('hexback', 'needlemouse/that_glitch_sky', -600, -300);
	setLuaSpriteScrollFactor('hexback', 0.9, 0.9);

	makeLuaSprite('sus', 'needlemouse/mountains_glitch', -500, 0);
	setLuaSpriteScrollFactor('sus', 1.1, 1.1);
	scaleObject('sus', 1.0, 1.0);

	makeLuaSprite('rus', 'needlemouse/ruins_glitch', -500, -300);
	setLuaSpriteScrollFactor('rus', 1.0, 1.0);
	scaleObject('rus', 1.1, 1.1);

	makeLuaSprite('wus', 'needlemouse/build_glitch', -400, 0);
	setLuaSpriteScrollFactor('wus', 1.0, 1.0);
	scaleObject('wus', 1.1, 1.1);
	
	makeLuaSprite('hexfront', 'needlemouse/CONK_CREET', -500, -300);
	setLuaSpriteScrollFactor('hexfront', 1, 1);
	scaleObject('hexfront', 1.1, 1.1);

	makeLuaSprite('stagecurtains', 'needlemouse/foreground_glitch', -500, 0);
	setLuaSpriteScrollFactor('stagecurtains', 1.1, 1.1);
	scaleObject('stagecurtains', 1.0, 1.0);

	addLuaSprite('hexback', false);
	addLuaSprite('sus', false);
	addLuaSprite('rus', false);
	addLuaSprite('wus', false);
	addLuaSprite('hexfront', false);
	addLuaSprite('stagecurtains', true);
end