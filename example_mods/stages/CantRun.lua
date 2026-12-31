function onCreate()
	-- background shit

	-- sprites that only load if Low Quality is turned off
	if not lowQuality then
		makeAnimatedLuaSprite('static', 'STATIC malediction', -400, -200);
		addAnimationByPrefix('static', 'staticBackground', 'staticBackground', 18, true);
		objectPlayAnimation('static', 'staticBackground', true);
		scaleObject('static', 1.3, 1.3);
		setProperty('static.visible', false);
		addLuaSprite('static', false);
	else
		makeAnimatedLuaSprite('static', 'STATIC malediction', -400, -200);
		addAnimationByPrefix('static', 'staticBackgroundSTATIC', 'staticBackgroundSTATIC', 18, true);
		objectPlayAnimation('static', 'staticBackgroundSTATIC', true);
		scaleObject('static', 1.3, 1.3);
		setProperty('static.visible', false);
		addLuaSprite('static', false);
	end

	makeLuaSprite('GreenHill', 'CantRun/GreenHill', -700, -300);
	scaleObject('GreenHill', 8, 8);
	setProperty('GreenHill.antialiasing', false);
	setProperty('GreenHill.visible', false);
	addLuaSprite('GreenHill', false);

	makeLuaSprite('Trees', 'CantRun/trees', -500, -120);
	scaleObject('Trees', 1.0, 1.0);
	addLuaSprite('Trees', false);

	makeLuaSprite('TallGrass', 'CantRun/GrassBack', -500, 20);
	scaleObject('TallGrass', 1.0, 1.0);
	addLuaSprite('TallGrass', false);

	makeLuaSprite('Grass', 'CantRun/Grass', -500, -120);
	scaleObject('Grass', 1.0, 1.0);
	addLuaSprite('Grass', false);

	makeLuaSprite('Top', 'CantRun/TopOverlay', -500, -60);
	scaleObject('Top', 1.0, 1.0);
	addLuaSprite('Top', false);

	makeLuaSprite('Front', 'CantRun/TreesFront', -850, -120);
	scaleObject('Front', 1.3, 1.3);
	addLuaSprite('Front', true);

	makeLuaSprite('black', 'blackscreen', 0, 0);
	addLuaSprite('black', false);

	makeLuaSprite('circle', 'StartScreens/Circle-you-cant-run', 1280, 0);
	addLuaSprite('circle', true);

	makeLuaSprite('text', 'StartScreens/Text-you-cant-run', -1280, 0);
	addLuaSprite('text', true);

	setObjectCamera('black', 'camother');
	setObjectCamera('circle', 'camother');
	setObjectCamera('text', 'camother');
end

function onEvent(name, value1, value2)
	if name == 'UCB Change BG' then 
		if value1 == 'pixel' then
			setProperty('GreenHill.visible', true);
			setProperty('static.visible', false);
			setProperty('TallGrass.visible', false);
			setProperty('Trees.visible', false);
			setProperty('Grass.visible', false);
			setProperty('GrassBack.visible', false);
			setProperty('Top.visible', false);
			setProperty('Front.visible', false);
		end
		if value1 == 'normal' then
			setProperty('GreenHill.visible', false);
			setProperty('static.visible', true);
			setProperty('TallGrass.visible', true);
			setProperty('Trees.visible', true);
			setProperty('Grass.visible', true);
			setProperty('GrassBack.visible', true);
			setProperty('Top.visible', true);
			setProperty('Front.visible', true);
		end
	end
end