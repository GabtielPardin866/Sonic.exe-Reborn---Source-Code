function onCreate()
    makeLuaSprite('Overlay', 'exe/Overlay3', -175, -75)
    scaleObject('Overlay', 0.8, 0.8)
    setObjectCamera('Overlay', 'hud')

    makeLuaSprite('face', 'EXEbg/jc_1', 270, -40);
	scaleObject('face', 0.75, 0.75);
	addLuaSprite('face', false);
	setObjectCamera('face', 'hud');
	setProperty('face.alpha', 0);
	
	makeLuaSprite('eyes', 'EXEbg/jc_2', 270, -40);
	scaleObject('eyes', 0.75, 0.75);
	addLuaSprite('eyes', false);
	setObjectCamera('eyes', 'hud');
	setProperty('eyes.alpha', 0);
end

function onStepHit()
    if curStep == 1 then -- Replace with your desired start step
        addLuaSprite('Overlay', false)
    end

    if curStep == 557 then -- Replace with your desired end step
        removeLuaSprite('Overlay', true)
    end
end

