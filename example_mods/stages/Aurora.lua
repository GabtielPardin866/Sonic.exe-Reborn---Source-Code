function onCreate()
	makeLuaSprite('Aurora','OMTBG',-300,-100)
	scaleObject('Aurora', 6.3, 6.3)
	addLuaSprite('Aurora')
	setProperty('Aurora.antialiasing', false); 
	-- Overlay sprite setup
	makeLuaSprite('Overlay', 'water', -300, -100) -- Overlay image is 'water'
	scaleObject('Overlay', 6.3, 6.3)
	setProperty('Overlay.alpha', 0) -- Start invisible
	addLuaSprite('Overlay', true) -- true = add above characters

	-- Apply shader (using 'effectWierd' as specified)
	runHaxeCode([[ 
		var shaderName = 'effectWierd';
		game.initLuaShader(shaderName);
		var shader0 = game.createRuntimeShader(shaderName);
		game.getLuaObject('Overlay').shader = shader0;
	]])
end

function onStepHit()
	if curStep == 1536 then -- Step to activate overlay
		doTweenAlpha('overlayFadeIn', 'Overlay', 0.5, 1, 'quadInOut')
	end
	if curStep == 1854 then -- Step to deactivate overlay
		doTweenAlpha('overlayFadeOut', 'Overlay', 0, 1, 'quadInOut')
	end
end