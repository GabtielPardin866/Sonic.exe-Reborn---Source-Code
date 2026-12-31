function onCreate()
	setProperty('skipCountdown', true);

    makeLuaSprite('Majin','Majinstage',-900,-250); 
    addLuaSprite('Majin', false);
	setProperty('Majin.alpha', 0);

    makeLuaSprite('Majin2','Majinstage2',-900,-250);
    --setProperty('Majin2.alpha', 0);
    addLuaSprite('Majin2', false);
    
    makeLuaSprite('L', 'L',-900,-250);
    setBlendMode('L', 'add');
    --setProperty('L.alpha',0);
    addLuaSprite('L',true);
	
	makeAnimatedLuaSprite('static', 'static/Bluestatic', 0, 0);
	addAnimationByPrefix('static', 'idle', 'menuSTATICNEW instance 1', 24, true);
	addLuaSprite('static', true);
	setObjectCamera('static', 'other');
	
	setProperty('gfGroup.alpha', 0);
end

function onStepHit()
	if curStep == 1 then
	doTweenAlpha('gone', 'static', 0.2, 2.3, 'smooth');
	end
	if curStep == 29 then
	doTweenAlpha('appear', 'static', 1, 0.3, 'smooth');
	end
	if curStep == 64 then
	--doTweenAlpha('goneagain', 'static', 0, 8, 'smoother');
	end
	if curStep == 160 then
	setProperty('static.alpha', 0);
	end
	if curStep > 160 then
	triggerEvent('Flash Event', '0.9', '130742'); 
	end
	if curStep == 862 then
	doTweenAlpha('appear', 'static', 0.7, 0.4, 'smooth');
	end
	if curStep == 912 then
	doTweenAlpha('goone', 'static', 0, 3, 'smoother');	
	end
end

function onSpawnNote(i)
    setPropertyFromGroup('notes', i, 'shader', nil)
    setPropertyFromGroup('notes', i, 'noteSplashData.r', 0x130742)
    setPropertyFromGroup('notes', i, 'noteSplashData.g', 0x130742)
    setPropertyFromGroup('notes', i, 'noteSplashData.b', 0x130742)
end

function onTweenCompleted(tag) --da dissapearing doors :) 
--only used at the beggining--
   if stringStartsWith(tag, 'appear') then
    setBlendMode('static', 'multiply');	
	end
end







