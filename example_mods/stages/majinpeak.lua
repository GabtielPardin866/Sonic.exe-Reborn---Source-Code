luaDebugMode = true

function onCreate()

		makeLuaSprite('ski','infinite-fun/Sky',-500,-400)
	addLuaSprite('ski')
	scaleObject('ski', 0.7, 0.7);
	setScrollFactor('ski', 0.3, 0.3);

	makeLuaSprite('clouds', 'majin/clouds', -200, -700);
	addLuaSprite('clouds', false);


	makeLuaSprite('rockTower', 'majin/rockTower', 200, -400);
	addLuaSprite('rockTower', false);
	makeLuaSprite('hillRight', 'majin/hillRight', 690, -400);
	addLuaSprite('hillRight', false);

	makeLuaSprite('hillLeft', 'majin/hillLeft', -250, -400);
	addLuaSprite('hillLeft', false);

	makeLuaSprite('ledgeLeft', 'majin/ledgeLeft', -350, 0);
	addLuaSprite('ledgeLeft', false);

	makeLuaSprite('ledgeRight', 'majin/ledgeRight', 950, -180);
	addLuaSprite('ledgeRight', false);
	setScrollFactor('ledgeRight', 0.98, 0.9);

	makeLuaSprite('mainPillar', 'majin/mainPillar', 0, 0);
	addLuaSprite('mainPillar', false);

	makeLuaSprite('overlay', 'majin/overlay', -750, -1300);
	addLuaSprite('overlay', true);
	setBlendMode('overlay', 'add');
	setProperty('overlay.alpha', 0.5);
	scaleObject('overlay', 1.2, 1.2);

	makeLuaSprite('shade', 'majin/shadow', 0, -300);
	addLuaSprite('shade', true);
	setBlendMode('shade', 'multiply');
	setProperty('shade.alpha', 0.4);
	scaleObject('shade', 1.2, 1.2)


end