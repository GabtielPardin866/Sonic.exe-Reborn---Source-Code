function onCreate()
	-- background shit
    makeAnimatedLuaSprite('fatalityBg1','fatal/launchbase',-1200,-800)
    addAnimationByPrefix('fatalityBg1','moviment','idle',14,true)
    setProperty('fatalityBg1.antialiasing',false)
    scaleObject('fatalityBg1',5.7,5.7)

    makeAnimatedLuaSprite('fatalityBg2','fatal/domain',-1200,-800)
    addAnimationByPrefix('fatalityBg2','moviment','idle',14,false)
    setProperty('fatalityBg2.antialiasing',false)
    scaleObject('fatalityBg2',5.7,5.7)

    makeAnimatedLuaSprite('fatalityBg2-5','fatal/domain2',-1200,-800)
    addAnimationByPrefix('fatalityBg2-5','moviment','idle',14,false)
    setProperty('fatalityBg2-5.antialiasing',false)
    scaleObject('fatalityBg2-5',5.7,5.7)

    makeAnimatedLuaSprite('fatalityBg3','fatal/truefatalstage',-1200,-800)
    addAnimationByPrefix('fatalityBg3','moviment','idle',14,true)
    setProperty('fatalityBg3.antialiasing',false)
    scaleObject('fatalityBg3',5.7,5.7)

            addLuaSprite('fatalityBg2-5')
            addLuaSprite('fatalityBg2')
	addLuaSprite('fatalityBg1', false);

end
function onBeatHit()
    objectPlayAnimation('fatalityBg2','moviment',false)
    objectPlayAnimation('fatalityBg2-5','moviment',false)
end

function onStepHit()
    if songName == 'Fatality' then
        if curStep == 256 then
            removeLuaSprite('fatalityBg1')
            addLuaSprite('fatalityBg2-5')
            addLuaSprite('fatalityBg2')

        end
        if curStep == 2495 then
            removeLuaSprite('fatalityBg2')
            addLuaSprite('fatalityBg3')
            setProperty('boyfriend.x',950)
            setProperty('boyfriend.y',820)
            setProperty('dad.x',750)
        end
    end

end
function onGameOver()
	playSound(getRandomInt(1, 2), 1, 'voiceJeff');
end