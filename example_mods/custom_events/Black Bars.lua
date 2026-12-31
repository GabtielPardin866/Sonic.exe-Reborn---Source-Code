function onCreate()
	makeLuaSprite('lyricbar1', 'Runway/widerscreen1', -100, 500);
	makeLuaSprite('lyricbar2', 'Runway/widerscreen2', -100, -500);
	setScrollFactor('lyricbar1', 0, 0)
	setScrollFactor('lyricbar2', 0, 0)
	scaleObject('lyricbar1', 0.8, 0.8);
	scaleObject('lyricbar2', 0.8, 0.8);
	setObjectCamera('lyricbar1', 'other');
	setObjectCamera('lyricbar2', 'other');
	addLuaSprite('lyricbar1', true) --true=infront
	addLuaSprite('lyricbar2', true) --true=infront
end

function onCreatePost()
	if songName == "Prey" then
		setObjectOrder('lyricbar1', getObjectOrder('Lyricalandhysterical') - 2)
		setObjectOrder('lyricbar2', getObjectOrder('Lyricalandhysterical') - 3)
	end
end

function onEvent(name, value1, value2)
    if name == "Black Bars" then
    	if value1 == "1" then
			doTweenY('abe', 'lyricbar1', -40, value2, 'quintOut')
			doTweenY('beees', 'lyricbar2', -110, value2, 'quintOut')
		else
			doTweenY('lyricbarA', 'lyricbar1', 500, value2, 'quintIn')
			doTweenY('lyricbarB', 'lyricbar2', -500, value2, 'quintIn')
		end
	end
end