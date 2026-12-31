function onEvent(name, value1, value2)

    if name == 'ScreamerTails' then

        makeLuaSprite('ScreemerTails', 'tailsjump', 0, 0);
        scaleObject('ScreemerTails', 0.7, 0.7)
        addLuaSprite('ScreemerTails', true);
        setObjectCamera('ScreemerTails', 'hud');
        runTimer('Adios', 0.2);
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'Adios' then
        setProperty('ScreemerTails.alpha', 0)
    end
end