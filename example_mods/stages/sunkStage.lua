function onCreate()

	makeLuaSprite('stage', 'sunky/stage', 0, -600);
	setLuaSpriteScrollFactor('stage', 1, 1);
    	scaleObject('stage', 1.12, 1.12)

	makeLuaSprite('bg', 'sunky/sunky BG', 0, -600);
	setLuaSpriteScrollFactor('bg', 1, 1);
    	scaleObject('bg', 1, 1)

	makeLuaSprite('Blackscreen', 'blackscreen', 0, 0);
	makeLuaSprite('Sunk', 'sunky/sunkage', 0, 0);
    setProperty('Sunk.alpha',0)

	addLuaSprite('bg', false);
	addLuaSprite('stage', false);

end

function onStepHit()
	if curStep == 1551 then
	addLuaSprite('Blackscreen', false);
	setObjectCamera('Blackscreen', 'hud')
	addLuaSprite('Sunk', false);
	setObjectCamera('Sunk', 'other')
	end
	if curStep == 1576 then
	doTweenAlpha('Sunk Fade', 'Sunk', 1, 1.7, 'linear');
	end
	if curStep == 1584 then
	removeLuaSprite('Blackscreen', false);
	removeLuaSprite('Sunk', false);
	end
end

