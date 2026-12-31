function onCreate()
	makeLuaSprite('milk','stagebgs/milk',-300,-100)
	addLuaSprite('milk')
	makeAnimatedLuaSprite('WaterfallsDEAD', 'stagebgs/milkshake/DancersAssets', -370, 440); 
	addAnimationByPrefix('WaterfallsDEAD', 'Waterfalls', 'Public Dance', 20, true); 
	objectPlayAnimation('WaterfallsDEAD','Waterfalls',true)
	 setLuaSpriteScrollFactor('WaterfallsDEAD', 1, 1);
	  scaleObject('WaterfallsDEAD', 0.8, 0.8);
	  addLuaSprite('WaterfallsDEAD', true);
	setProperty('WaterfallsDEAD.visible', true);
	makeLuaSprite('ball','stagebgs/milkshake/balls-hehe',-300,-800)
	addLuaSprite('ball', true);
end