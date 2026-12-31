function onCreate()

	function goodNoteHit()
		health = getProperty('health')
		if getProperty('health') > 0 then
			setProperty('health', health - 0.0223);
		end
	end
	setProperty('health', 2);

	makeLuaSprite('trikerybg_1', 'satanBG/trikerybg_1', -600, -300);
	setScrollFactor('trikerybg_1', 0.6, 0.6);
	
	makeLuaSprite('trikerybg_2', 'satanBG/trikerybg_2', -600, -300);
	setScrollFactor('trikerybg_2', 0.7, 0.7);
	
	makeLuaSprite('trikerybg_3', 'satanBG/trikerybg_3', -600, -300);
	setScrollFactor('trikerybg_3', 0.7, 0.7);
	
	makeLuaSprite('trikerybg_4', 'satanBG/trikerybg_4', -600, -300);
	setScrollFactor('trikerybg_4', 0.8, 0.8);
	
	makeLuaSprite('trikerybg_5', 'satanBG/trikerybg_5', -600, -300);
	setScrollFactor('trikerybg_5', 0.9, 0.9);
	
	makeLuaSprite('trikerybg_6', 'satanBG/trikerybg_6', -600, -300);
	setScrollFactor('trikerybg_6', 1, 1);
	
	makeLuaSprite('trikerybg_7', 'satanBG/trikerybg_7', -600, -300);
	setScrollFactor('trikerybg_7', 1.1, 1.1);
	
	makeLuaSprite('trikerybg_8', 'satanBG/trikerybg_8', -600, -300);
	setScrollFactor('trikerybg_8', 1.2, 1.2);
	
	addLuaSprite('trikerybg_1');
	addLuaSprite('trikerybg_2');
	addLuaSprite('trikerybg_3');
	addLuaSprite('trikerybg_4');
	addLuaSprite('trikerybg_5');
	addLuaSprite('trikerybg_6');
	addLuaSprite('trikerybg_7', true);
	addLuaSprite('trikerybg_8', true);
	
	makeLuaSprite('BlackVG', 'BlackVG', 0, 0);
	addLuaSprite('BlackVG', true);
	setObjectCamera('BlackVG', 'other');
	
function onUpdate(elapsed)
	
if curStep == 272 then

		setProperty('BlackVG.visible',false)
		
function onUpdate(elapsed)


	
if curStep == 544 then

		setProperty('trikerybg_8.visible',false)
		setProperty('trikerybg_7.visible',false)
		setProperty('trikerybg_6.visible',false)
		setProperty('trikerybg_5.visible',false)
		setProperty('trikerybg_4.visible',false)
		
	makeLuaSprite('spookyfloor', 'satanBG/spookyfloor', -600, -150);
	setScrollFactor('spookyfloor', 1, 1);
	
	addLuaSprite('spookyfloor');

end
end
end
end
end