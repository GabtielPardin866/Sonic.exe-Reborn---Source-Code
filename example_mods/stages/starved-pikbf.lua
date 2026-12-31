function onCreate()
	-- background shit
	makeLuaSprite('Stardust', 'Prey/stardustBgTransparent', -600, -300);
	setScrollFactor('Stardust', 0.9, 0.9);

	addLuaSprite('Stardust', false);

	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end