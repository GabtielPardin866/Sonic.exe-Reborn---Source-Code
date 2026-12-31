function onCreate()

	makeLuaSprite('wech', 'wech', -1000, -550);
	setScrollFactor('wech', 1, 1);
	scaleLuaSprite('wech', 1.4, 1.4);
	addLuaSprite('wech', false);
	



	setProperty('timeBar.color', getColorFromHex('ff0015'))
	noteTweenX("NoteMove1", 0, -1000, 0.5, cubeInOut)
	noteTweenX("NoteMove2", 1, -1000, 0.5, cubeInOut)
	noteTweenX("NoteMove3", 2, -1000, 0.5, cubeInOut)
	noteTweenX("NoteMove4", 3, -1000, 0.5, cubeInOut)
end