local triggerStep = 1440
local shaderActive = false
local t = 0

function onCreatePost()
    shader4supported = runHaxeCode("return FlxG.stage.context3D.gl.getString(0x1F03).indexOf('GL_EXT_gpu_shader4') != -1")

	if shadersEnabled and shader4supported then
		ShaderName = 'Nightime'
		initLuaShader(ShaderName)
		makeLuaSprite('camShader')
		makeGraphic('camShader', screenWidth, screenHeight)
		setSpriteShader('camShader', ShaderName)
		addLuaSprite('camShader', false)
		setProperty('camShader.visible', false)

		addHaxeLibrary("FlxCamera", "flixel")

        
	end
end

function onStepHit()
    if curStep == triggerStep and shadersEnabled and shader4supported then
        startShader()
    end
end

function startShader()
    if shaderActive then
        return
    end

    shaderActive = true
    setProperty('camShader.visible', true)

    runHaxeCode([[ 
        var camOpp = new FlxCamera();
        camOpp.bgColor = 0;
        setVar('camOpp', camOpp);

        var camOppNotes = new FlxCamera();
        camOppNotes.bgColor = 0;
        setVar('camOppNotes', camOppNotes);

        FlxG.cameras.remove(game.camHUD, false);
        FlxG.cameras.remove(game.camOther, false);

        FlxG.cameras.add(camOpp, false);
        FlxG.cameras.add(game.camHUD, false);
        FlxG.cameras.add(camOppNotes, false);
        FlxG.cameras.add(game.camOther, false);

        var filters = [new ShaderFilter(game.getLuaObject('camShader').shader)];
        camOpp.setFilters(filters);
        camOppNotes.setFilters(filters);

        for (note in game.opponentStrums)
            note.camera = camOppNotes;
        for (note in game.unspawnNotes) if (!note.mustPress)
            note.camera = camOppNotes;
        for (note in game.notes) if (!note.mustPress)
            note.camera = camOppNotes;

        game.dadGroup.camera = camOpp;
    ]])
end

function onUpdate(elapsed)
	if shaderActive and shadersEnabled and shader4supported then
		runHaxeCode([[
			var camOpp = getVar('camOpp');
			if (camOpp._filters.length != 0) camOpp._filters[0].shader.data.iTime.value = [ ]]..t..[[ ];

			var camOppNotes = getVar('camOppNotes');
			if (camOppNotes._filters.length != 0) camOppNotes._filters[0].shader.data.iTime.value = [ ]]..t..[[ ];

			camOpp.zoom = game.camGame.zoom;
			camOpp.scroll.x = game.camGame.scroll.x;
			camOpp.scroll.y = game.camGame.scroll.y;

			camOppNotes.zoom = game.camHUD.zoom;
		]])
		t = t + elapsed
	end
end