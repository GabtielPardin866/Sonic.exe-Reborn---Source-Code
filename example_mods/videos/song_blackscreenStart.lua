function onCreate()
    makeLuaSprite('black', '', 0, 0);
    makeGraphic('black', 1280, 720, '000000');
    setObjectCamera('black', 'other');
    addLuaSprite('black', true);
function onSongStart()
    doTweenAlpha('blackFadeOut', 'black', 0, 3, 'quartOut');
    end
end