function onCreate()
    -- welcome to my schooolhouse!!
    makeLuaSprite('hereSchool', 'exe/bald/hereSchoolSus', 0, 80);
    setScrollFactor('hereSchool', 1, 1);
    scaleObject('hereSchool', 1.0, 1.0)
    setProperty("hereSchool.antialiasing", false)


    addLuaSprite('hereSchool', false);

    close(true);
end