function onCreate()
	makeLuaSprite('sc', 'exe/Savannah of death/sky', -450, -230)
	setScrollFactor('sc', 0.9, 0.9)
        scaleObject('sc', 4, 4)
	addLuaSprite('sc', false)
	setProperty('sc.antialiasing', false);

	makeAnimatedLuaSprite('re', 'exe/Savannah of death/bg-floor', -570, -210)
	addAnimationByPrefix('re', 'glig', 'higuysitsSUP3RZ6andLSRisholdingmehostagetoturntheseintospritesheets', 16, true)
	setScrollFactor('re', 1, 1)
	scaleObject('re', 2.2, 2.2)
	addLuaSprite('re', false)
	setProperty('re.antialiasing', false);
end

