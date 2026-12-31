function onEvent(name, value1, value2)-- evento foda la eeeleee
    if name == 'legends' then
        setTextString('lyric', value1)  -- put the text here, like (setTextString('yourtag', value1))
        setTextColor('lyric', value2)-- and the color with (setTextColor('yourtag', value2))
        setObjectCamera('lyric', 'other')-- changes the camera of the text
    end
end

-- the basics...
function onCreate()
    makeLuaText('lyric', '', screenWidth, 0, 545)-- don't touch this
    addLuaText('lyric')-- nor this
    setTextSize('lyric', 40)-- text size
    setTextFont('lyric', 'vcr.ttf')-- text font, only change ('caution.ttf')
end

-- to change the font, put the one you want in the "fonts" folder
-- that's it




-- Script feito por ReiWolf ;D
