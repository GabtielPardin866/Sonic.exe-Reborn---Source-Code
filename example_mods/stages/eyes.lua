local opponentDrain = false

-- create the stage, visibility. onCreatePost workspace
function onCreatePost()
    makeAnimatedLuaSprite('asshole', 'yourself/asshole', 425, 200)
    addAnimationByPrefix('asshole','motherfucker instance','motherfucker instance',5,true)
    addLuaSprite('asshole')
    setProperty('asshole.alpha', 0)
    scaleObject('asshole', 0.65, 0.65)

    makeLuaSprite('bg', 'yourself/cave/bg', -1000, -300);
    setScrollFactor('bg', 0.9, 0.9);
    scaleObject('bg', 2.3, 2.3)

    makeLuaSprite('cavebacking1', 'yourself/cave/cavebacking1', -1200, -200);
    setScrollFactor('cavebacking1', 0.9, 0.9);
    scaleObject('cavebacking1', 0.7, 0.7)

    makeLuaSprite('cavebacking2', 'yourself/cave/cavebacking2', -1000, 200);
    setScrollFactor('cavebacking2', 0.9, 0.9);
    scaleObject('cavebacking2', 0.7, 0.7)
    -- lmao so i did cave backing 1 and 2 blindly it took the longest to do and i hated it. it is not accurate at all and im sorry please fix programmer friends
    makeLuaSprite('cavebase', 'yourself/cave/cavebase', -1600, -800);
    setScrollFactor('cavebase', 0.9, 0.9);
    scaleObject('cavebase', 0.8, 0.8)

    makeLuaSprite('floor', 'yourself/cave/floor', -1000, 600);
    setScrollFactor('floor', 0.95, 0.95);
    scaleObject('floor', 0.85, 0.85)

    makeLuaSprite('speakers', 'yourself/cave/speakers', -400, -800);
    setScrollFactor('speakers', 0.9, 0.9);
    scaleObject('speakers', 0.8, 0.8)

    addLuaSprite('bg')
    addLuaSprite('cavebacking1')
    addLuaSprite('cavebacking2')
    addLuaSprite('cavebase')
    addLuaSprite('speakers')
    addLuaSprite('floor')

    setProperty('bg.visible', false);
    setProperty('cavebacking1.visible', false);
    setProperty('cavebacking2.visible', false);
    setProperty('cavebase.visible', false);
    setProperty('floor.visible', false);
    setProperty('speakers.visible', false)

    setProperty('boyfriend.visible', false);
    setProperty('gf.visible', false);
    setProperty('dad.alpha', 0);
    setProperty('iconP2.alpha', 0)
    setProperty('camHUD.alpha', 0)
    setProperty('skipCountdown', true)

    return Function_Continue -- makes it work and stuff
end

--onSongStart instance, for statue guy. onStepHit has slight delay so use this instead
function onSongStart()
    objectPlayAnimation('asshole', 'motherfucker instance', false)

    doTweenAlpha('epicTween', 'asshole', 1, 24, 'linear')
end

--onStepHit, where all the timed events and stuff go. couldve used a seperate script but meh screw u
function onStepHit()
    if curStep == 118 then
        doTweenAlpha('epicTween', 'camHUD', 0.72, 3, 'linear')
    elseif curStep == 390 then
        doTweenAlpha('epicTween', 'asshole', -1, 4, 'linear')
        doTweenAlpha('epicTween', 'camHUD', -1, 2, 'linear')
    elseif curStep == 410 then
        doTweenAlpha('epicTween', 'dad', 1, 5, 'linear')
        removeLuaSprite('asshole')
        local opponentDrain = true
    elseif curStep == 560 then
        doTweenAlpha('epicTween', 'camHUD', 0.72, 2, 'linear')
    elseif curStep == 702 then
        --stage goes in and out, tried to make as accurate as possible
        setProperty('boyfriend.visible', true)
        setProperty('iconP2.alpha', 1)

        setProperty('bg.visible', true);
        setProperty('cavebacking1.visible', true);
        setProperty('cavebacking2.visible', true);
        setProperty('cavebase.visible', true);
        setProperty('floor.visible', true);
        setProperty('speakers.visible', true)

        setProperty('defaultCamZoom', 0.6)
    elseif curStep == 1344 then
        setProperty('boyfriend.visible', false)

        setProperty('bg.visible', false);
        setProperty('cavebacking1.visible', false);
        setProperty('cavebacking2.visible', false);
        setProperty('cavebase.visible', false);
        setProperty('floor.visible', false);
        setProperty('speakers.visible', false)

        setProperty('defaultCamZoom', 0.9)
    elseif curStep == 1760 then
        setProperty('boyfriend.visible', true)

        setProperty('bg.visible', true);
        setProperty('cavebacking1.visible', true);
        setProperty('cavebacking2.visible', true);
        setProperty('cavebase.visible', true);
        setProperty('floor.visible', true);
        setProperty('speakers.visible', true)

        setProperty('defaultCamZoom', 0.7)
    elseif curStep == 2304 then
        setProperty('boyfriend.visible', false);
        setProperty('camHUD.visible', false);
        setProperty('dad.visible', false)

        setProperty('bg.visible', false);
        setProperty('cavebacking1.visible', false);
        setProperty('cavebacking2.visible', false);
        setProperty('cavebase.visible', false);
        setProperty('floor.visible', false);
        setProperty('speakers.visible', false)
    end
end
--drain (this doesnt work i dont think)
function opponentNoteHit(id, direction, noteType, isSustain)
    if opponentDrain == true and getHealth() > 0.05 then
        setProperty('health', getProperty('health') - 0.017)
    end
end

-- quick note, i did all of this shit without source so pain and agony. i feel like i deserve this plug if you're reading this so
-- twitch.tv/xbtoad discord.gg/UTZF67n youtube.com/c/btoad twitter.com/xbtoad thanks i love you all goodbye