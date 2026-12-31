function onCreate()
	-- background shit
	makeLuaSprite('TailsBG', 'TailsBG', -100, -200);
	setLuaSpriteScrollFactor('TailsBG', 0.9, 0.9);
	addLuaSprite('TailsBG', false);
	makeLuaSprite('black_vignette', 'black_vignette', 0, 0);
	addLuaSprite('black_vignette', true)
	setObjectCamera('black_vignette', 'other');
	
	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end