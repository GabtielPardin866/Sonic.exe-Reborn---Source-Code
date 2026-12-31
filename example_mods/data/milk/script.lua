function onCreatePost()
    addVCREffect('camgame')
    addVCREffect('camhud', false)
end
function onStepHit()
    -- Step 1024: GF flies up and vanishes
    if curStep == 1024 then
        doTweenY('gfFlyAway', 'gf', getProperty('gf.y') - 1000, 1.5, 'cubeIn')
        runTimer('gfGone', 2.0)
    end

    -- Step 1581: GF pops back into existence
    if curStep == 1581 then
        cancelTween('gfFlyAway') 
        
        -- Reset her position
        setProperty('gf.y', getProperty('gf.y') + 1000) 
        
        -- Reset visibility and alpha
        setProperty('gf.visible', true)
        setProperty('gf.alpha', 1)
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'gfGone' then
        setProperty('gf.visible', false)
    end
end

function onTweenCompleted(tag)
    -- Safety check: if she finishes flying, hide her alpha
    if tag == 'gfFlyAway' then
        setProperty('gf.alpha', 0)
    end
end