function onCreate()

	makeLuaSprite('Overlay', 'exe/Overlay3', -175, -75);
	scaleObject('Overlay', 0.8, 0.8);
                setObjectCamera('Overlay', 'hud');
	addLuaSprite('Overlay', false);
	
	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end