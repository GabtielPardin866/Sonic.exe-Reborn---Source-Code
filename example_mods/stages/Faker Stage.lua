function onCreate()

     makeLuaSprite('theSky','faker/sky',-100,-200)
	 addLuaSprite('theSky',false) 
     setLuaSpriteScrollFactor('theSky', 0.2, 0.2);
    
     makeLuaSprite('theCity','faker/mountains',-100,-400)
	 addLuaSprite('theCity',false) 
     setLuaSpriteScrollFactor('theCity', 0.3, 0.6);

	 makeLuaSprite('theGround','faker/grass',-150,-400)
	 addLuaSprite('theGround',false) 
     setLuaSpriteScrollFactor('theGround', 1.0, 1.0);

	 makeLuaSprite('theHalfPipe','faker/trees',-400,-400)
	 addLuaSprite('theHalfPipe',false) 
     setLuaSpriteScrollFactor('theHalfPipe', 1.0, 1.0);

	 makeLuaSprite('thePillars','faker/pillars',-200,-400)
	 addLuaSprite('thePillars',false) 
     setLuaSpriteScrollFactor('thePillars', 1.0, 1.0);

	 makeLuaSprite('thePipe','faker/plants',-500,-400)
	 addLuaSprite('thePipe',false) 
     setLuaSpriteScrollFactor('thePipe', 1.0, 1.0);
end

function onBeatHit( ... )--for every beat
    -- body
end

function onStepHit( ... )-- for every step
    -- body
end

function onUpdate( ... )
	-- body
end