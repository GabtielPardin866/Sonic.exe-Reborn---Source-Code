function onCreate()

	makeLuaSprite('funsky','funstage/sonicFUNsky', -300, 0);
	setScrollFactor('funsky', 0.8, 0.8);
    addLuaSprite('funsky');
	makeLuaSprite('backbush','funstage/Bush2', -300, 150);
	setScrollFactor('backbush', 1, 1);
    addLuaSprite('backbush');
	makeAnimatedLuaSprite('backbop','funstage/Majin Boppers Back', 0, -250);
	setScrollFactor('backbop', 0.9, 1);
	addAnimationByPrefix('backbop', 'bopback', 'MajinBop2 instance', 26, true);
	objectPlayAnimation('backbop', 'bopback', false);
    addLuaSprite('backbop');	
	makeLuaSprite('frontbush','funstage/Bush 1', -150, 350);
	setScrollFactor('frontbush', 1, 1);
    addLuaSprite('frontbush');	
	makeAnimatedLuaSprite('frontbop','funstage/Majin Boppers Front', -350, -300);
	setScrollFactor('frontbop', 0.9, 1);
	addAnimationByPrefix('frontbop', 'bopfront', 'MajinBop1 instance', 26, true);
	objectPlayAnimation('frontbop', 'bopfront', false);
    addLuaSprite('frontbop');
	makeLuaSprite('funfloor','funstage/floor BG', -400, 550);
	setScrollFactor('funfloor', 1, 1);
    addLuaSprite('funfloor');
	makeAnimatedLuaSprite('fg1','funstage/majin FG1', 1200, 750);
	setScrollFactor('fg1', 0.9, 1);
	addAnimationByPrefix('fg1', 'bop1', 'majin front bopper', 26, true);
	objectPlayAnimation('fg1', 'bop1', false);
	setObjectOrder('fg1',10);
    addLuaSprite('fg1');
	makeAnimatedLuaSprite('fg2','funstage/majin FG2', -400, 750);
	setScrollFactor('fg2', 0.9, 1);
	addAnimationByPrefix('fg2', 'bop2', 'majin front bopper2', 28, true);
	objectPlayAnimation('fg2', 'bop2', false);	
	setObjectOrder('fg2',11);
    addLuaSprite('fg2');

end