function onCreate()
	-- background shit
        makeLuaSprite('Sky','exe/pirate hallway/Sky', -815, -300);
	setScrollFactor('Sky', 0.9, 0.9);
	scaleObject('Sky', 1.0, 1.0);

        makeLuaSprite('number','exe/pirate hallway/NumbersFront', -815, -300);
	setScrollFactor('number', 0.9, 0.9);
	scaleObject('number', 1.0, 1.0);

        makeAnimatedLuaSprite('M','exe/pirate hallway/MonitorBop', 0, -250);
	addAnimationByPrefix('M', 'MonitorBopi', 'MonitorBop', 12, true);
	setScrollFactor('M', 0.9, 0.9);
	scaleObject('M', 0.7, 0.7);

	addLuaSprite('Sky', false);
	addLuaSprite('number', false);
        addLuaSprite('M', false);

end