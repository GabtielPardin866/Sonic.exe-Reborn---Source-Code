function onCreate()
	-- background shit
	makeLuaSprite('skky', 'background/bgpart1', -400, -300);
        scaleObject('skky', 1.6, 1.6);

        makeLuaSprite('shit-3', 'background/shit-3', -880,800);
	scaleObject('shit-3', 0.6, 0.6);

	makeAnimatedLuaSprite('water', 'background/water',-480, 1100);
	addAnimationByPrefix('water', 'water', 'dance', 16, true);
	objectPlayAnimation('water', 'dance', true);
	scaleObject('water', 1, 1);

        makeLuaSprite('shit-2', 'background/shit-2', 0, -100);
	setScrollFactor('shit-2', 0.7, 0.7);
        scaleObject('shit-2', 1.1, 1.1);

        makeLuaSprite('shit-1', 'background/shit-1', 0, -50);
	setScrollFactor('shit-1', 0.8, 0.8);
        scaleObject('shit-1', 1.1, 1.1);

        makeLuaSprite('shit', 'background/shit', 0, 0);
	setScrollFactor('shit', 0.9, 0.9);
        scaleObject('shit', 1.1, 1.1);

	makeLuaSprite('grass', 'background/floor', 0, 0);
	scaleObject('grass', 1.1, 1.1);

	makeLuaSprite('grass-1', 'background/floor-2', 2750, 0);
	scaleObject('grass-1', 1.1, 1.1);

	makeLuaSprite('stuff', 'background/stuff', 0, 0);
	scaleObject('stuff', 1.1, 1.1);

        makeLuaSprite('stuff-1', 'background/stuff-1', 950, 70);
	scaleObject('stuff-1', 1.1, 1.1);
	
        addLuaSprite('skky', false);
        addLuaSprite('shit-3', false);
        addLuaSprite('water', false);
        addLuaSprite('shit-2', false);
        addLuaSprite('shit-1', false);
        addLuaSprite('shit', false);
	addLuaSprite('grass-1', false);
	addLuaSprite('grass', false);
	addLuaSprite('stuff', false);
	addLuaSprite('stuff-1', false);

	
	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end