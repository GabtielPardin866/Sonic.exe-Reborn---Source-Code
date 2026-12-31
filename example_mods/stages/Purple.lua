function onCreate()


	makeLuaSprite('Grass', 'purponk/machines', -800, 20);
	scaleObject('Grass', 1.2, 1.2);


	makeAnimatedLuaSprite('room', 'purponk/room', -800, -120);
	addAnimationByPrefix('room', 'anim', 'anim', 0, true);
	scaleObject('room', 1.4, 1.4);
	makeLuaSprite('AAA', 'purponk/springsonie', -600, -60);
	scaleObject('AAA', 1.2, 1.2);
	makeAnimatedLuaSprite('SKIB', 'purponk/child-front', -800, -100);
	addAnimationByPrefix('SKIB', 'anim', 'anim', 16, true);
	scaleObject('SKIB', 1.4, 1.4);
	

	addLuaSprite('room', false);
	addLuaSprite('Grass', false);	
	addLuaSprite('AAA', false);
	addLuaSprite('SKIB', true);


	setProperty('room.visible', true);
	setProperty('machines.visible', true);
	addLuaSprite('springsonie', false);
	setProperty('child-front.visible', true);
end
