function onCreate()
	makeAnimatedLuaSprite('bg', 'Critical-Error/critical_sonics_stage', 0, 0);
	scaleObject('bg', 1, 1);
	addAnimationByPrefix('bg','idle','critical sonic stage',13,true);
	addLuaSprite('bg');
	
	makeLuaSprite('bbg', 'Critical-Error/bsod', 0, 0);
	scaleObject('bbg', 1, 1);
	addLuaSprite('bbg');
	setProperty('bbg.alpha', 0);
	
	makeLuaSprite('rbg', 'Critical-Error/rsod', 0, 0);
	scaleObject('rbg', 1, 1);
	addLuaSprite('rbg');
	setProperty('rbg.alpha', 0);
	
	makeLuaSprite('healthbar', 'fatalHealth', 247, 895);
	scaleObject('healthbar', 1.5, 1.6);
	addLuaSprite('healthbar', true);
	setObjectCamera('healthbar','other');	
	
	setProperty('gfGroup.alpha', 0);
	
	runHaxeCode([[
    FlxG.autoPause = false;
    alwaysOnTop: true   
	]])
end 

function onSpawnNote(i)
    setPropertyFromGroup('notes', i, 'shader', nil)
    setPropertyFromGroup('notes', i, 'noteSplashData.r', 0xff0000)
    setPropertyFromGroup('notes', i, 'noteSplashData.g', 0x00ff00)
    setPropertyFromGroup('notes', i, 'noteSplashData.b', 0x0000ff)
end
function onUpdatePost()
    if startedCountdown and not inGameOver then
        for i = 0, 7 do
            setPropertyFromGroup('strumLineNotes', i, 'shader', nil)
        end
    end
end

function onStepHit()
	if curStep == 1024 then
	setProperty('boyfriendGroup.alpha', 0);
	setProperty('bbg.alpha', 1);
	end
	if curStep == 1279 then
	doTweenAlpha('fadeEventTween', 'bbg', 0, 2, 'linear');	
	doTweenAlpha('fadeEventTween', 'rbg', 1, 2, 'linear');	
	end
	if curStep == 1312 then
    for i = 0, getProperty('opponentStrums.length') do
        setPropertyFromGroup('opponentStrums',i,'visible',false)
        setPropertyFromGroup('opponentStrums',i,'x',-9999)
    end	
	
	setProperty('scoreTxt.visible', 0)
	setProperty("timeTxt.visible", false);
	setProperty("timeBar.visible", false)
	setProperty("timeBarBG.visible", false)
    setProperty('healthBar.x', 9999);
    setProperty('startTimer.finished', true)
	setProperty('showRating', false);
	setProperty('showComboNum', false);		
	
	setProperty('healthbar.alpha', 0);
	setProperty('rbg.alpha', 1);
	setProperty('bbg.alpha', 0);
	setProperty('bg.alpha', 0);	
	end
end

function onMoveCamera(focus)
     if focus == 'boyfriend' then
          setProperty('defaultCamZoom', 3.69);
          doTweenZoom('screenZoom', 'camGame', 0.85, camTimer(getMidpointX('boyfriend'), getMidpointX('dad'), getMidpointY('boyfriend'), getMidpointY('dad'), getProperty('cameraSpeed')), 'quintOut');
     else
          setProperty('defaultCamZoom', 2.69);
          doTweenZoom('screenZoom', 'camGame', 0.65, camTimer(getMidpointX('boyfriend'), getMidpointX('dad'), getMidpointY('boyfriend'), getMidpointY('dad'), getProperty('cameraSpeed')), 'quintOut');
     end
end

function camTimer(a,b,c,d,e,f,g)
     return ((((a/b)+(c/d)-e)/f)-g)
end

function onCreatePost()
    setPropertyFromClass('GameOverSubstate', 'characterName', 'bf-fatal-death');
end