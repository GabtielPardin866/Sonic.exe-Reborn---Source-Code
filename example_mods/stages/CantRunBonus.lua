function onCreate()
	-- background shit
	makeLuaSprite('GreenHill', 'CantRun/GreenHill', -700, -300);
	scaleObject('GreenHill', 8, 8)

	-- sprites that only load if Low Quality is turned off
	if not lowQuality then
	makeLuaSprite('TallGrass', 'CantRun/GrassBack', -500, -120);
	scaleObject('TallGrass', 1.0, 1.0);

    makeLuaSprite('Trees', 'CantRun/trees', -500, -120);
	scaleObject('Trees', 1.0, 1.0);

	makeLuaSprite('Grass', 'CantRun/Grass', -500, -120);
	scaleObject('Grass', 1.0, 1.0);

	makeLuaSprite('Top', 'CantRun/TopOverlay', -500, -120);
	scaleObject('Top', 1.0, 1.0);

	makeLuaSprite('Front', 'CantRun/TreesFront', -800, -120);
	scaleObject('Front', 1.2, 1.0);
	setProperty('GreenHill.antialiasing', false);

	end

	addLuaSprite('GreenHill', false);
	addLuaSprite('TallGrass', false);
	addLuaSprite('Trees', false);
	addLuaSprite('Grass', false);
	addLuaSprite('Top', false);
	addLuaSprite('Front', true);
	setProperty('GreenHill.visible', false);
	setProperty('TallGrass.visible', true);
	setProperty('Trees.visible', true);
	setProperty('Grass.visible', true);
	setProperty('GrassBack.visible', true);
	setProperty('Top.visible', false);
	setProperty('Front.visible', true);

end
function onEvent(name,value1,value2)
	if name == 'UCB Change BG' then 

		if value1 == 'pixel' then
	setProperty('GreenHill.visible', true);
	setProperty('TallGrass.visible', false);
	setProperty('Trees.visible', false);
	setProperty('Grass.visible', false);
	setProperty('GrassBack.visible', false);
	setProperty('Top.visible', false);
	setProperty('Front.visible', false);

		end

		if value1 == 'normal' then
	setProperty('GreenHill.visible', false);
	setProperty('TallGrass.visible', true);
	setProperty('Trees.visible', true);
	setProperty('Grass.visible', true);
	setProperty('GrassBack.visible', true);
	setProperty('Top.visible', true);
	setProperty('Front.visible', true);
		end
	end
end