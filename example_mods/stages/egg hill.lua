
function onCreate()
	makeLuaSprite('obj7', 'exe/egg hill/grass', -100, -100)
	setObjectOrder('obj7', 1)
	scaleObject('obj7', 7, 7)
	setProperty('obj7.antialiasing', false)
	addLuaSprite('obj7', true)

	makeLuaSprite('obj2', 'exe/egg hill/column', -100, -615)
	setObjectOrder('obj2', 0)
	scaleObject('obj2', 7, 7)
	setProperty('obj2.antialiasing', false)
	addLuaSprite('obj2', true)
	
	makeLuaSprite('obj4', 'exe/egg hill/cloud', -100, -800)
	setObjectOrder('obj4', 0)
	scaleObject('obj4', 7, 7)
	setProperty('obj4.antialiasing', false)
	addLuaSprite('obj4', true)
	
        makeLuaSprite('obj5', 'exe/egg hill/sky', -100, -500)
	setObjectOrder('obj5', 0)
	scaleObject('obj5', 7, 7)
	setProperty('obj5.antialiasing', false)
	addLuaSprite('obj5', true)
end