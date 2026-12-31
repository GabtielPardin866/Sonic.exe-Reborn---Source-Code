function onCreate()
	makeLuaSprite('ski','infinite-fun/Sky',-700,-400)
	addLuaSprite('ski')
	scaleObject('ski', 1.2, 1.2);
	setScrollFactor('ski', 0.3, 0.3);
	makeLuaSprite('milk','infinite-fun/Grass',-300,-100)
	addLuaSprite('milk')
	makeAnimatedLuaSprite('WaterfallsDEAD', 'infinite-fun/MajinGG', -370, 440); 
	addAnimationByPrefix('WaterfallsDEAD', 'Waterfalls', 'Idle', 20, true); 
	objectPlayAnimation('WaterfallsDEAD','Waterfalls',true)
	 setLuaSpriteScrollFactor('WaterfallsDEAD', 1, 1);
	  scaleObject('WaterfallsDEAD', 0.5, 0.5);
	  addLuaSprite('WaterfallsDEAD', false);
	setProperty('WaterfallsDEAD.visible', true);
	makeAnimatedLuaSprite('Waterfalls', 'infinite-fun/MajinGG', -50, 480); 
	addAnimationByPrefix('Waterfalls', 'Waterfalls', 'Idle', 20, true); 
	objectPlayAnimation('Waterfalls','Waterfalls',true)
	 setLuaSpriteScrollFactor('Waterfalls', 1, 1);
	  scaleObject('Waterfalls', 0.5, 0.5);
	  addLuaSprite('Waterfalls', false);
	setProperty('Waterfalls.visible', true)
	makeAnimatedLuaSprite('DJ', 'infinite-fun/dj', 700, 380); 
	addAnimationByPrefix('DJ', 'Waterfalls', 'dj', 20, true); 
	objectPlayAnimation('DJ','Waterfalls',true)
	 setLuaSpriteScrollFactor('DJ', 1, 1);
	  scaleObject('DJ', 1, 1);
	  addLuaSprite('DJ', false);
	setProperty('DJ.visible', false);
	makeLuaSprite('ball','infinite-fun/Lights',-300, -100)
	addLuaSprite('ball', true);
end