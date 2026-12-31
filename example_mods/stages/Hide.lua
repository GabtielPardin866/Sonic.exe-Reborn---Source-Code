function onCreate()

	makeLuaSprite('ourple', 'too-slow/light', 370, 170)
	addLuaSprite('ourple');
	scaleLuaSprite('ourple', 1, 1);
	
	makeLuaSprite('bg', 'too-slow/1back', 0, 0);
	addLuaSprite('bg');
	setProperty('bg.alpha', 0);
		scaleLuaSprite('bg', 1, 1);
	
	makeLuaSprite('fire', 'too-slow/2fire', 0, 0);
	addLuaSprite('fire');
	setProperty('fire.alpha', 0);
		scaleLuaSprite('fire', 1, 1);
	
	makeLuaSprite('firewall', 'too-slow/3firewall', 0, 0);
	addLuaSprite('firewall');
	setProperty('firewall.alpha', 0);
		scaleLuaSprite('firewall', 1, 1);
	
	makeLuaSprite('plants', 'too-slow/4plants', 0, 0);
	addLuaSprite('plants');
	setProperty('plants.alpha', 0);
		scaleLuaSprite('plants', 1, 1);
	
	makeLuaSprite('rock', 'too-slow/5rocks', 0, 0);
	addLuaSprite('rock');	
	setProperty('rock.alpha', 0);
		scaleLuaSprite('rock', 1, 1);
	
	makeLuaSprite('bush', 'too-slow/6bushes', 0, 0);
	addLuaSprite('bush');
	setProperty('bush.alpha', 0);
		scaleLuaSprite('bush', 1, 1);

	makeLuaSprite('ground', 'too-slow/7ground', 0, -100);
	addLuaSprite('ground');
	setProperty('ground.alpha', 0);
		scaleLuaSprite('ground', 1.1, 1.1);
	
	makeLuaSprite('gfrock', 'too-slow/rock', 1000, 800);
	addLuaSprite('gfrock');
	setProperty('gfrock.alpha', 0);
		scaleLuaSprite('gfrock', 1, 1);
	
	makeLuaSprite('fg', 'too-slow/8foreground', 0, 0);
	addLuaSprite('fg', true);
	setProperty('fg.alpha', 0);
		scaleLuaSprite('fg', 1.1, 1.1);
--Start of the black screen
		makeLuaSprite('blackscreen', 'blackscreen', -500, -500)
    setObjectCamera('blackscreen', 'other')
    scaleObject('blackscreen', 1, 1) -- 2560x1400 from -500,-500 already covers the whole screen
    addLuaSprite('blackscreen', true) -- Set to true to be on top
--End of black screen
    makeLuaSprite('circle', 'StartScreens/Circle-too-slow', 1280,0)
    addLuaSprite('circle', true)

    makeLuaSprite('text', 'StartScreens/Text-too-slow', -1280,0)
    addLuaSprite('text', true)

    setObjectCamera('circle', 'camother')
    setObjectCamera('text', 'camother')
end
--More Black screen BS
function onCreatePost()
	setProperty('gf.alpha', 0);
	setProperty('blackscreen.alpha', 1); -- Make sure black is fully visible at start
end

function onSongStart()
	doTweenAlpha('blackFadeOut', 'blackscreen', 0, 4, 'linear'); -- 4 seconds fade out when song starts
end
-- No more black screen BS 
function onStepHit()
	if curStep == 557 then
	setProperty('bg.alpha', 1);	
	setProperty('fire.alpha', 1);
	setProperty('firewall.alpha', 1);
	setProperty('plants.alpha', 1);
	setProperty('rock.alpha', 1);
	setProperty('bush.alpha', 1);
	setProperty('ground.alpha', 1);
	setProperty('gfrock.alpha', 1);
	setProperty('fg.alpha', 1);
	
	setProperty('gf.alpha', 1);
	end
end
