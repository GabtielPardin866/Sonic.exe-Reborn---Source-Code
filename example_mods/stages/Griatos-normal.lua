function onCreate()
	-- background shit
	makeLuaSprite('Grass', 'Grass', -800, -80); 
	setScrollFactor('Grass', 1.0, 1.0);
	scaleObject('Grass', 1.0, 1.0);

	makeLuaSprite('sky', 'sky', -600, -140); 
	setScrollFactor('sky', 0.3, 0.3);
	scaleObject('sky', 0.9, 0.9);


	addLuaSprite('sky', false);
	addLuaSprite('Grass', false);
end