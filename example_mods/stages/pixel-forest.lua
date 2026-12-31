function onCreate()
	-- background shit
    makeLuaSprite('Sky','exe/confront/ARMA_BG_BACK',-190,-341)
   scaleObject('Sky', 2.7, 2.4);
	setProperty('Sky.antialiasing', false);

    makeLuaSprite('fore','exe/confront/ARMA_BG_FORE',-190,-341)
   scaleObject('fore', 2.7, 2.4);
	setProperty('fore.antialiasing', false);

    makeLuaSprite('main','exe/confront/ARMA_BG_MAIN',-190,-341)
   scaleObject('main', 2.7, 2.4);
	setProperty('main.antialiasing', false);

	addLuaSprite('Sky', false);
	addLuaSprite('main', false);
	addLuaSprite('fore', true);
end
