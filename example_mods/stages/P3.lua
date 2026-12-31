	function onCreate()
-- Stage1

	makeLuaSprite('TopBushes', 'TripleTrouble/Souls/TopBushes', -750, 670);
	setScrollFactor('TopBushes', 1.0, 1.0);
	scaleObject('TopBushes',2.5, 2.5);
	setObjectCamera('TopBushes', 'game')

	makeLuaSprite('FGTree2', 'TripleTrouble/Souls/FGTree2', -750, 670);
	setScrollFactor('FGTree2', 1.0, 1.0);
	scaleObject('FGTree2',2.5, 2.5);
	setObjectCamera('FGTree2', 'game')

	makeLuaSprite('FGTree1', 'TripleTrouble/Souls/FGTree1', -750, 670);
	setScrollFactor('FGTree1', 1.0, 1.0);
	scaleObject('FGTree1',2.2, 2.2);
	setObjectCamera('FGTree1', 'game')

	
	addLuaSprite('TopBushes', false);
	addLuaSprite('FGTree2', true);
	addLuaSprite('FGTree1', true);

	
	makeLuaSprite('black', 'blackscreen', 0,0)
    addLuaSprite('black', false)
   makeLuaSprite('circle', 'StartScreens/Circle-triple-trouble', 1280,0)
    addLuaSprite('circle', true)

    makeLuaSprite('text', 'StartScreens/Text-triple-trouble', -1280,0)
    addLuaSprite('text', true)

    setObjectCamera('black', 'camother')
    setObjectCamera('circle', 'camother')
    setObjectCamera('text', 'camother')

 -- Stage2

	makeAnimatedLuaSprite('NewTitleMenuBG', 'TripleTrouble/NewTitleMenuBG', -750, 670);
	addAnimationByPrefix('NewTitleMenuBG', 'NewTitleMenuBG', 'NewTitleMenuBG', 30, true);
	objectPlayAnimation('NewTitleMenuBG', 'Idle', true);
	scaleObject('NewTitleMenuBG', 14.4, 14.4);
	setScrollFactor('NewTitleMenuBG', 1.2, 1.2);
	setObjectCamera('NewTitleMenuBG', 'game')

	makeLuaSprite('xeno1', 'TripleTrouble/Xenophanes/xeno1', -750, 670);
	setScrollFactor('xeno1', 1.0, 1.0);
	scaleObject('xeno1',2.5, 2.5);
	setObjectCamera('xeno1', 'game')

	makeLuaSprite('xeno1t', 'xeno1/Xenophanes/xeno1t', -750, 670);
	setScrollFactor('xeno1t', 1.0, 1.0);
	scaleObject('xeno1t',2.5, 2.5);
	setObjectCamera('xeno1t', 'game')
	
	addLuaSprite('NewTitleMenuBG', false);
	addLuaSprite('xeno1', false);
	addLuaSprite('xeno1t', true);
	
 -- Stage3

	makeAnimatedLuaSprite('NewTitleMenuBG2', 'TripleTrouble/NewTitleMenuBG2', -750, 670);
	addAnimationByPrefix('NewTitleMenuBG2', 'NewTitleMenuBG2', 'NewTitleMenuBG2', 30, true);
	objectPlayAnimation('NewTitleMenuBG2', 'Idle', true);
	scaleObject('NewTitleMenuBG2', 14.4, 14.4);
	setScrollFactor('NewTitleMenuBG2', 1.2, 1.2);
	addLuaSprite('NewTitleMenuBG2', false);
	setObjectCamera('NewTitleMenuBG2', 'game')

	makeLuaSprite('xeno2', 'TripleTrouble/Xenophanes/xeno2', -750, 670);
	setScrollFactor('xeno2', 1.0, 1.0);
	scaleObject('xeno2',2.5, 2.5);
	addLuaSprite('xeno2', false);
	setObjectCamera('xeno2', 'game')

	makeLuaSprite('xeno2t', 'xeno1/Xenophanes/xeno2t', -750, 670);
	setScrollFactor('xeno2t', 1.0, 1.0);
	scaleObject('xeno2t',2.5, 2.5);
	addLuaSprite('xeno2t', true);
	setObjectCamera('xeno2t', 'game')

	setProperty('glitch.visible', true);
	setProperty('BackBush.visible', true);
	setProperty('TTTrees.visible', true);
	setProperty('TopBushes.visible', true);
	setProperty('FGTree2.visible', true);
	setProperty('FGTree1.visible', true);
	setProperty('NewTitleMenuBG.visible', false);
	setProperty('xeno1t.visible', false);
	setProperty('xeno1.visible', false);
	setProperty('xeno2t.visible', false);
	setProperty('xeno2.visible', false);
	setProperty('NewTitleMenuBG2.visible', false);
     
end