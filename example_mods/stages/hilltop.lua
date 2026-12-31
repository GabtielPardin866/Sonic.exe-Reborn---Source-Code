function onCreate()
	-- background shit
	makeLuaSprite('HillTopBG', 'HillTopBG', -1500, -1000);
	setScrollFactor('HillTopBG', 1, 1);
         
        scaleObject('HillTopBG', 1.0, 1.0)

         

	addLuaSprite('HillTopBG', false);
	
	
	close(true);--For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end