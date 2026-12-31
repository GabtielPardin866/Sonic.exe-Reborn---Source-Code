
function onCreate()
	makeLuaSprite('BBB', 'hill/Sky', 0, 60);
	addLuaSprite('BBB', false);
	setScrollFactor('BBB', 0.7, 0.8);
	scaleObject('BBB', 1.7, 1.7);

	makeLuaSprite('YouStupidNig', 'hill/clouds', 0, 60);
	addLuaSprite('YouStupidNig', false);
	setScrollFactor('YouStupidNig', 0.7, 0.8);
	scaleObject('YouStupidNig', 1.7, 1.7);

	makeLuaSprite('mount', 'hill/mount', 440, 530);
	addLuaSprite('mount', false);
	setScrollFactor('mount', 0.7, 0.8);

	makeLuaSprite('bush', 'hill/bush', 0, 750);
	addLuaSprite('bush', false);
	setScrollFactor('bush', 0.85, 1.0)

	makeLuaSprite('tree', 'hill/tree', -150, 350);
	addLuaSprite('tree', false);

	makeLuaSprite('hill', 'hill/hill', 0, 1100);
	addLuaSprite('hill', false);

	makeLuaSprite('overRock', 'hill/overRock', -150, 800);
	addLuaSprite('overRock', true);
	setScrollFactor('overRock', 0.85, 1.0);	

	makeLuaSprite('blackOver', 'hill/blackBlur', 0, 700);
	addLuaSprite('blackOver', true);
	setBlendMode('blackOver', 'multiply');


end
