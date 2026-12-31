-- Stage Stuff
function onCreate()
	makeLuaSprite('seemslikefarmland', 'Cycles/floor', -400, -250);
	makeLuaSprite('sharpcrap', 'Cycles/hills1', -400, -250);
	makeLuaSprite('yummy', 'Cycles/tree', -500, -200);
	makeLuaSprite('thing1', 'Cycles/smallflower', -900, -100);
	makeLuaSprite('thing2', 'Cycles/smallflower2', -500, -200);
	
	makeAnimatedLuaSprite('static', 'static/StaticEvent', -400, -200);
	addAnimationByPrefix('static', 'Static', 'Static', 24, true);
	scaleObject('static', 6, 6);	
	makeAnimatedLuaSprite('defnotknux', 'Cycles/NotKnuckles_Assets', 300, -50);
	addAnimationByPrefix('defnotknux', 'hans', 'Notknuckles', 24, true);
	makeAnimatedLuaSprite('BruhFlower', 'Cycles/WeirdAssFlower_Assets', -200, 50);
	addAnimationByPrefix('BruhFlower', 'staring', 'flower', 24, true);

	scaleObject('readthefiletitlelol', 6.0, 6.0);
	scaleObject('defnotknux', 0.0, 0.0);
	scaleObject('BruhFlower', 1.1, 1.1);
	scaleObject('ppsky', 0.7, 0.7);
	scaleObject('seemslikefarmland', 0.9, 0.9);
	scaleObject('sharpcrap', 0.9, 0.9);
	scaleObject('yummy', 0.9, 0.9);
	scaleObject('thing1', 0.9, 0.9);
	scaleObject('thing2', 0.9, 0.9);

	setScrollFactor('ppsky', 0.9, 0.9);
	setScrollFactor('sharpcrap', 0.8, 0.8);

	addLuaSprite('static', false);
	addLuaSprite('sharpcrap', false)
	addLuaSprite('seemslikefarmland', false)
	addLuaSprite('yummy', false)
	addLuaSprite('BruhFlower', false)
	addLuaSprite('thing1', false)
	addLuaSprite('thing2', false)
	addLuaSprite('defnotknux', false)
end