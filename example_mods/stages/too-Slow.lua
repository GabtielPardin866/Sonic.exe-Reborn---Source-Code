bgX = -900;
bgY = -350;
scale = 1.4;

function onCreate()
	makeLuaSprite('sky', 'sonic1/BGSky', bgX, bgY);
	setLuaSpriteScrollFactor('sky', 1, 1);
	scaleObject('sky', scale, scale);
	addLuaSprite('sky', false);

	makeLuaSprite('midtrees1', 'sonic1/TreesMidBack', bgX, bgY);
	scaleObject('midtrees1', scale, scale);
	addLuaSprite('midtrees1', false);

	makeLuaSprite('midtrees', 'sonic1/TreesMid', bgX, bgY);
	scaleObject('midtrees', scale, scale);
	addLuaSprite('midtrees', false);

	makeLuaSprite('outertrees', 'sonic1/TreesOuterMid', bgX, bgY);
	scaleObject('outertrees', scale, scale);
	addLuaSprite('outertrees', false);

	makeLuaSprite('outertrees1', 'sonic1/TreesOuterMid2', bgX, bgY);
	scaleObject('outertrees1', scale, scale);
	addLuaSprite('outertrees1', false);

	makeLuaSprite('treesleft', 'sonic1/TreesLeft', bgX, bgY);
	scaleObject('treesleft', scale, scale);
	addLuaSprite('treesleft', false);

	makeLuaSprite('treesright', 'sonic1/TreesRight', bgX, bgY);
	scaleObject('treesright', scale, scale);
	addLuaSprite('treesright', false);

	makeLuaSprite('outerbushBottom', 'sonic1/OuterBush', bgX, bgY);
	scaleObject('outerbushBottom', scale, scale);
	addLuaSprite('outerbushBottom', false);

	makeLuaSprite('grass', 'sonic1/Grass', bgX, bgY);
	scaleObject('grass', scale, scale);
	addLuaSprite('grass', false);

	makeLuaSprite('knux', 'sonic1/DeadKnux', bgX, bgY);
	scaleObject('knux', scale, scale);
	addLuaSprite('knux', false);

	makeLuaSprite('tail1', 'sonic1/DeadTailz1', bgX, bgY);
	scaleObject('tail1', scale, scale);
	addLuaSprite('tail1', false);

	makeLuaSprite('egg', 'sonic1/DeadEgg', bgX, bgY);
	scaleObject('egg', scale, scale);
	addLuaSprite('egg', false);

	makeLuaSprite('tailshead', 'sonic1/DeadTailz', bgX, bgY);
	scaleObject('tailshead', scale, scale);
	addLuaSprite('tailshead', true);

	makeLuaSprite('tail2', 'sonic1/DeadTailz2', bgX, bgY);
	scaleObject('tail2', scale, scale);
	addLuaSprite('tail2', true);

	makeLuaSprite('tail', 'sonic1/TAIL', bgX, bgY);
	scaleObject('tail', scale, scale);
	addLuaSprite('tail', true);

	makeLuaSprite('fg', 'sonic1/TreesFG', bgX, bgY);
	scaleObject('fg', scale, scale);
	addLuaSprite('fg', false);




	makeLuaSprite('black', 'blackscreen', 0,0)
    addLuaSprite('black', false)
   makeLuaSprite('circle', 'StartScreens/Circle-too-slow', 1280,0)
    addLuaSprite('circle', true)

    makeLuaSprite('text', 'StartScreens/Text-too-slow', -1280,0)
    addLuaSprite('text', true)

    setObjectCamera('black', 'camother')
    setObjectCamera('circle', 'camother')
    setObjectCamera('text', 'camother')
end