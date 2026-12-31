function onCreate()
	makeLuaSprite('alan', 'gate/floor', -750, -480);
	setLuaSpriteScrollFactor('alan', 1, 1);
	scaleObject('alan', 1.2, 1.2);
	addLuaSprite('alan', false);

	setProperty('Cream.visible', false);

	makeAnimatedLuaSprite('Cream', 'gate/alice', 430, 750); 
	addAnimationByPrefix('Cream', 'alice', 'twitch', 10, true); 
	objectPlayAnimation('Cream','alice',true)
	 setLuaSpriteScrollFactor('Cream', 1, 1);
	  scaleObject('Cream', 1, 1);
	  addLuaSprite('Cream', false);


end
