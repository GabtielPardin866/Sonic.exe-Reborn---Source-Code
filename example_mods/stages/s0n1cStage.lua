function onCreate()

	makeLuaSprite('obj1', 'floor', -18, -236)
	setObjectOrder('obj1', 0)
	scaleObject('obj1', 3, 3)
        setProperty('obj1.antialiasing', false)
	addLuaSprite('obj1', true)
	
	makeLuaSprite('obj4', 'sky', -982, -84)
	setObjectOrder('obj4', 0)
	scaleObject('obj4', 5.8, 5.8)
	setScrollFactor('obj4', 0.7, 0.7)
        setProperty('obj4.antialiasing', false)
	addLuaSprite('obj4', true)
	
end
