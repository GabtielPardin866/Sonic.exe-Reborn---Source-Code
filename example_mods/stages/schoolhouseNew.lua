-- im, sonic the hedgehog!
function onCreate()
	makeAnimatedLuaSprite('schoolhouse', 'bgs/schoolhouse/schoolhouse', -550, 250)
    addAnimationByPrefix('schoolhouse', 'normal', 'Schoolhouse', 6, true)
	setProperty('schoolhouse.antialiasing', false);
	setScrollFactor('schoolhouse', 1, 1)
    scaleObject('schoolhouse', 2, 2);
	
	makeAnimatedLuaSprite('schoolhouseDark', 'bgs/schoolhouse/schoolhouseDark', -550, 250)
    addAnimationByPrefix('schoolhouseDark', 'dark', 'SchoolhouseDark', 6, true)
	setProperty('schoolhouseDark.antialiasing', false);
	setScrollFactor('schoolhouseDark', 1, 1)
    scaleObject('schoolhouseDark', 2, 2);
	setProperty('schoolhouseDark.alpha', 0);
	
	addLuaSprite('schoolhouse', false)
	addLuaSprite('schoolhouseDark', false)
end

function onCreatePost()
	setProperty('gf.alpha', 0);
	setProperty('boyfriend.alpha', 0);
end

function onEvent(name, value1, value2)
    if name == "Stage Phase" then
		phase = tonumber(value1);
	
        if phase == 1 then
			setProperty('schoolhouse.alpha', 1);
			setProperty('schoolhouseDark.alpha', 0);
		end
		if phase == 2 then
			setProperty('schoolhouse.alpha', 0);
			setProperty('schoolhouseDark.alpha', 1);
		end
    end
end

function onUpdate()
	if curStep < 126 then
		triggerEvent('Camera Follow Pos', '640', '1050')
	end
	if curStep > 127 then
		if mustHitSection then
			-- bf
			setProperty('defaultCamZoom', 0.45)
			triggerEvent('Camera Follow Pos', '640', '1050')
		else
			-- educator
			setProperty('defaultCamZoom', 0.65)
			triggerEvent('Camera Follow Pos', '640', '1110')
		end
	end
end