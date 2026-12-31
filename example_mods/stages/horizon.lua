function onCreate()
	-- background shit
	makeLuaSprite('BGPixel', 'exe/chaotixBG/horizonsky', -1450, -825);

    makeAnimatedLuaSprite('FuckedupBg', 'exe/chaotixBG/corrupt_background', -1300, -500);
	addAnimationByPrefix('FuckedupBg', 'idle', 'corrupt background', 24, true);
	scaleObject('FuckedupBg', 1, 1);
    setProperty('FuckedUpBg.visible', 'true')

	makeLuaSprite('FGPixel', 'exe/chaotixBG/horizonFg', -1450, -825);
	
	makeLuaSprite('FuckedupFg', 'exe/chaotixBG/horizonFuckedUp', -1450, -825);
	setLuaSpriteScrollFactor('FuckedupFg', 0.9, 0.9);
    setProperty('FuckedUpFg.visible', 'false')

    makeAnimatedLuaSprite('AmyBg', 'exe/chaotixBG/BG_amy', 1105, 425);
	addAnimationByPrefix('AmyBg', 'idle', 'amy bobbing', 24, true);
    addAnimationByPrefix('AmyBg', 'fear', 'amy fear', 24, true);
	scaleObject('AmyBg', 5, 5);
    setProperty('AmyBg.antialiasing', 'true');

    makeAnimatedLuaSprite('CharmyBg', 'exe/chaotixBG/BG_charmy', 950, 325);
    addAnimationByPrefix('CharmyBg', 'idle', 'charmy bobbing', 24, true);
    addAnimationByPrefix('CharmyBg', 'fear', 'charmy fear', 24, true);
    scaleObject('CharmyBg', 5, 5);
    setProperty('CharmyBg.antialiasing', 'true');

    makeAnimatedLuaSprite('MightyBg', 'exe/chaotixBG/BG_mighty', 515, 430);
    addAnimationByPrefix('MightyBg', 'idle', 'mighty bobbing', 24, true);
    addAnimationByPrefix('MightyBg', 'fear', 'mighty fear', 24, true);
    scaleObject('MightyBg', 5, 5);
    setProperty('MightyBg.antialiasing', 'true');

    makeAnimatedLuaSprite('EspioBg', 'exe/chaotixBG/BG_espio', 1310, 445);
    addAnimationByPrefix('EspioBg', 'idle', 'espio bobbing', 24, true);
    addAnimationByPrefix('EspioBg', 'fear', 'espio fear', 24, true);
    scaleObject('EspioBg', 5, 5);
    setProperty('EspioBg.antialiasing', 'true');

    makeAnimatedLuaSprite('KnucklesBg', 'exe/chaotixBG/BG_knuckles', -55, 395);
	addAnimationByPrefix('KnucklesBg', 'idle', 'knuckles bobbing', 24, true);
    addAnimationByPrefix('KnucklesBg', 'fear', 'knuckles fear', 24, true);
	scaleObject('KnucklesBg', 5.25, 5.25);
    setProperty('KnucklesBg.antialiasing', 'true');

    makeAnimatedLuaSprite('VectorBg', 'exe/chaotixBG/BG_vector', -225, 405);
	addAnimationByPrefix('VectorBg', 'idle', 'vector bobbing', 24, true);
    addAnimationByPrefix('VectorBg', 'fear', 'vector fear', 24, true);
	scaleObject('VectorBg', 5, 5);
    setProperty('VectorBg.antialiasing', 'true');

    makeLuaSprite('blackout', "", -1450, -825);
	makeGraphic('blackout', 4000, 2560, '000000');
    setProperty('blackout.visible', false);

    addLuaSprite('FuckedupBg', false);
	addLuaSprite('FuckedupFg', false);
	addLuaSprite('BGPixel', false);
	addLuaSprite('FGPixel', false);
    addLuaSprite('AmyBg', false);
    addLuaSprite('CharmyBg', false);
    addLuaSprite('MightyBg', false);
    addLuaSprite('EspioBg', false);
    addLuaSprite('KnucklesBg', false);
    addLuaSprite('VectorBg', false);
end