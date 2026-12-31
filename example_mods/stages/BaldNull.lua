function onCreate()
    makeLuaSprite('nullstageback', 'exe/bald/hereschoolSus', 0, 80);
    setScrollFactor('nullstageback', 1, 1);
    scaleObject('nullstageback', 1, 1)
    setProperty("nullstageback.antialiasing", false)


    addLuaSprite('nullstageback', false);

    close(true);
end