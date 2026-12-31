
function onCreate()
	makeLuaSprite('obj7', 'exe/horizong/ground', -2061, -523)
	setObjectOrder('obj7', 0)
	scaleObject('obj7', 3, 3)
	setProperty('obj7.antialiasing', false)
	addLuaSprite('obj7', false)
	
	makeLuaSprite('obj8', 'exe/horizong/sky', -2061, -691)
	setObjectOrder('obj8', 0)
	scaleObject('obj8', 3, 3)
	setProperty('obj8.antialiasing', false)
	addLuaSprite('obj8', true)	
end