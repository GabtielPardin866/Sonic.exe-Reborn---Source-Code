function onCreate()
	-- background shit
	makeLuaSprite('Sunshine', 'TailsDoll/Sunshine', -600, -300);
	setScrollFactor('Sunshine', 0.9, 0.9);

	makeLuaSprite('Black', 'blackscreen', -600, -300);
	setScrollFactor('Sunshine', 0.9, 0.9);

	addLuaSprite('Black', false);
	addLuaSprite('Sunshine', false);

	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end