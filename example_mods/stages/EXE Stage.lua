local bfx = 200;
local bfy = 0;
local zoomshit = 0;
local xx = 500;
local yy = 100;
local xx2 = 500;
local yy2 = 170;
local ofs = 15;
local followchars = false;
local del = 0;
local del2 = 0;

function goodNoteHit()
	health = getProperty('health')
	if getProperty('health') > 0 then
        setProperty('health', health - 0.0223);
    end
end

function onSongStart()
	setProperty('timeBar.color', getColorFromHex('ff0015'))
		noteTweenX("NoteMove1", 0, -1000, 0.5, cubeInOut)
		noteTweenX("NoteMove2", 1, -1000, 0.5, cubeInOut)
		noteTweenX("NoteMove3", 2, -1000, 0.5, cubeInOut)
		noteTweenX("NoteMove4", 3, -1000, 0.5, cubeInOut)
	end

function onCreate()

	setProperty('health', 2);
	setProperty('cameraSpeed', 2.2);

     makeLuaSprite('theSky','faker/sky',-500,-200)
	 addLuaSprite('theSky',false) 
     setLuaSpriteScrollFactor('theSky', 0.2, 0.2);

     makeLuaSprite('theMountains','faker/ground',-500,-400)
	 addLuaSprite('theMountains',false) 
     setLuaSpriteScrollFactor('theMountains', 0.3, 0.6);

	 makeAnimatedLuaSprite('theGround','faker/ExeAnimatedBGAssets',-600,-400)
	 addAnimationByPrefix('theGround','fire','ExeBGAnim',19,true)
	 addLuaSprite('theGround',false)
	 objectPlayAnimation('theGround','ExeBGAnim',true)

	 makeLuaSprite('theCorpse','faker/TailsCorpse',450,430)
	 addLuaSprite('theCorpse',false) 
     setLuaSpriteScrollFactor('theCorpse', 1.0, 1.0);
	 
end

function onBeatHit( ... )--for every beat
    --body
end

function onStepHit( ... )-- for every step
    -- body
end

function onUpdate( ... )
	-- body
end