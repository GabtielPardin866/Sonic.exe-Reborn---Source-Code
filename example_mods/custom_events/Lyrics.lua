function onEvent(name, value1, value2)
    local var string = (value1)
    local var color = (value2)
    if name == "Lyrics" then

        makeLuaText('captions', 'Lyrics go here', 1250, 0, 300)
        setTextString('captions',  '' .. string)
        setTextFont('captions', 'sonic1.ttf')
        setTextColor('captions', color)
        setTextSize('captions', 50);
        addLuaText('captions')
	setObjectCamera('captions', 'other');
        setTextAlignment('captions', 'center')
        --removeLuaText('captions', true)
        
    end
end

