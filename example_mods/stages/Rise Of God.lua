function onCreate()
	-- sprites that only load if Low Quality is turned off
	if not lowQuality then
	makeLuaSprite('TallGrass', 'RiseBG/GrassBack', -700, -120);
	scaleObject('TallGrass', 1.3, 1.2);

    makeLuaSprite('Trees', 'RiseBG/trees', -700, -420);
	scaleObject('Trees', 1.3, 1.4);

	makeLuaSprite('Grass', 'RiseBG/Grass', -700, -320);
	scaleObject('Grass', 1.3, 1.3);

	makeLuaSprite('Top', 'RiseBG/TopOverlay', -800, -450);
	scaleObject('Top', 1.4, 1.6);

	makeLuaSprite('Front', 'RiseBG/BushesFront', -800, -390);
	scaleObject('Front', 1.4, 1.4);

	end

	addLuaSprite('Trees', false);
	addLuaSprite('TallGrass', false);
	addLuaSprite('Grass', false);
	addLuaSprite('Top', true);
	addLuaSprite('Front', true);
	setProperty('Trees.visible', true);
	setProperty('TallGrass.visible', true);
	setProperty('Grass.visible', true);
	setProperty('GrassBack.visible', true);
	setProperty('Top.visible', true);
	setProperty('Front.visible', true);

end