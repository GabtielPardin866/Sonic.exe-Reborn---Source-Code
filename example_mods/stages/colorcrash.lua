function onCreate()
	setProperty('cameraSpeed', 100)
	setObjectOrder('boyfriendGroup', 0)
	setObjectOrder('dadGroup', 1)

	makeLuaSprite('1', 'stage/colorcrash/1', -720, -842)
	setScrollFactor('1', 0.8, 0.8)
	setObjectOrder('1', 0)
	scaleObject('1', 1.3, 1.3)
	addLuaSprite('1', true)
	
	makeLuaSprite('2', 'stage/colorcrash/2', -600, -842)
	setScrollFactor('2', 0.85, 0.85)
	setObjectOrder('2', 1)
	scaleObject('2', 1.3, 1.3)
	addLuaSprite('2', true)
	
	makeLuaSprite('3', 'stage/colorcrash/3', -730, -572)
	setScrollFactor('3', 0.7, 0.7)
	setObjectOrder('3', 2)
	scaleObject('3', 1.3, 1.3)
	addLuaSprite('3', true)
	
	makeLuaSprite('4', 'stage/colorcrash/4', -720, -722)
	setObjectOrder('4', 3)
	scaleObject('4', 1.3, 1.3)
	addLuaSprite('4', true)
	
	makeLuaSprite('5', 'stage/colorcrash/5', -740, -762)
	setObjectOrder('5', 4)
	scaleObject('5', 1.3, 1.3)
	addLuaSprite('5', true)
	
	makeLuaSprite('6', 'stage/colorcrash/6', -740, -852)
	setObjectOrder('6', 5)
	scaleObject('6', 1.3, 1.3)
	addLuaSprite('6', true)
	
	makeLuaSprite('7', 'stage/colorcrash/7', -719, -732)
	setObjectOrder('7', 6)
	scaleObject('7', 1.3, 1.3)
	addLuaSprite('7', true)
	
	makeLuaSprite('8', 'stage/colorcrash/8', -719, -732)
	setObjectOrder('8', 6)
	scaleObject('8', 1.3, 1.3)
	addLuaSprite('8', true)
	
	makeLuaSprite('9', 'stage/colorcrash/9', -723, -872)
	setScrollFactor('9', 0.9, 0.9)
	setObjectOrder('9', 10)
	scaleObject('9', 1.3, 1.3)
	addLuaSprite('9', true)
	
	makeLuaSprite('10', 'stage/colorcrash/10', -723, -732)
	setScrollFactor('10', 0.9, 0.9)
	setObjectOrder('10', 11)
	scaleObject('10', 1.3, 1.3)
	addLuaSprite('10', true)
	
	makeLuaSprite('11', 'stage/colorcrash/11', -723, -852)
	setScrollFactor('11', 0.9, 0.9)
	setObjectOrder('11', 12)
	scaleObject('11', 1.3, 1.3)
	addLuaSprite('11', true)

	makeAnimatedLuaSprite('mightyanim', 'characters/mighty/mighty', 1600, 370)
	addAnimationByPrefix('mightyanim', 'anim', 'illsaveyou', 24, false)
	setProperty('mightyanim.alpha', 0)
	setObjectOrder('mightyanim', 9)
	addLuaSprite('mightyanim', true)
end
function onStepHit()
	if curStep == 5 then
		setProperty('cameraSpeed', 1)
	end
	if curStep == 1088 then
		setProperty('boyfriend.alpha', 0)
		setProperty('mightyanim.alpha', 1)
		playAnim('mightyanim', 'anim', true)
	end
	if curStep == 1104 then
		setProperty('boyfriend.alpha', 1)
		setProperty('mightyanim.alpha', 0)
	end
end