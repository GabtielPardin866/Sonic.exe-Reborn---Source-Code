function onCreate()
	makeLuaSprite('ourple', 'too-slow/light', 370, 130)
	addLuaSprite('ourple');
	
	makeLuaSprite('bg', 'too-slow/1back', 0, 0);
	addLuaSprite('bg');
	setProperty('bg.alpha', 0);
	
	makeLuaSprite('fire', 'too-slow/2fire', 0, 0);
	addLuaSprite('fire');
	setProperty('fire.alpha', 0);
	
	makeLuaSprite('firewall', 'too-slow/3firewall', 0, 0);
	addLuaSprite('firewall');
	setProperty('firewall.alpha', 0);
	
	makeLuaSprite('plants', 'too-slow/4plants', 0, 0);
	addLuaSprite('plants');
	setProperty('plants.alpha', 0);
	
	makeLuaSprite('rock', 'too-slow/5rocks', 0, 0);
	addLuaSprite('rock');	
	setProperty('rock.alpha', 0);
	
	makeLuaSprite('bush', 'too-slow/6bushes', 0, 0);
	addLuaSprite('bush');
	setProperty('bush.alpha', 0);

	makeLuaSprite('ground', 'too-slow/7ground', 0, 0);
	addLuaSprite('ground');
	setProperty('ground.alpha', 0);
	
	makeLuaSprite('gfrock', 'too-slow/rock', 1000, 800);
	addLuaSprite('gfrock');
	setProperty('gfrock.alpha', 0);
	
	makeLuaSprite('fg', 'too-slow/8foreground', 0, 0);
	addLuaSprite('fg', true);
	setProperty('fg.alpha', 0);
end

function onCreatePost()
	setProperty('gf.alpha', 0);
end

function onStepHit()
	if curStep == 303 then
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
