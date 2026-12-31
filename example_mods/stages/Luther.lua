function onCreate()
	-- background shit
	makeLuaSprite('Luther', 'Luther/herwor', -750, -450);
	setScrollFactor('Luther', 1.0, 1.0);
	scaleObject('Luther', 1.8, 1.8);

	addLuaSprite('Luther', false);
	
	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end