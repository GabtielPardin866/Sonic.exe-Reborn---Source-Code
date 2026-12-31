function onCreate()
	makeLuaSprite('blue', 'stage/emerald/blue', -1514, -594)
	setObjectOrder('blue', 0)
	scaleObject('blue', 2.2, 2.2)
	addLuaSprite('blue', false)
	
	makeLuaSprite('ehzback', 'stage/emerald/ehzback', -1641, -435)
	setObjectOrder('ehzback', 1)
	scaleObject('ehzback', 2.2, 2.2)
	setScrollFactor('ehzback', 0.8, 0.8)
	addLuaSprite('ehzback', false)
	
	makeAnimatedLuaSprite('ehzground', 'stage/emerald/ehzground', -363, -584)
	setObjectOrder('ehzground', 2)
	scaleObject('ehzground', 2.2, 2.2)
	addAnimationByPrefix('ehzground', 'anim', 'EHZGROUND0', 24, true)
	playAnim('ehzground', 'anim', true)
	addLuaSprite('ehzground', false)

	makeAnimatedLuaSprite('ashuraanim', 'characters/sonic/extras/ashuraanim', 44, -538)
	addAnimationByPrefix('ashuraanim', 'anim', 'MIDSONG', 24, false)
	setProperty('ashuraanim.alpha', 0)
	addLuaSprite('ashuraanim', false)
end

function onStepHit()
	if curStep == 1920 then
		setProperty('dad.alpha', 0)
		setProperty('ashuraanim.alpha', 1)
		playAnim('ashuraanim', 'anim', true)
	end
	if curStep == 1936 then
		addLuaScript('lc/emerald/ashuradrain')
		setProperty('dad.alpha', 1)
		setProperty('ashuraanim.alpha', 0)
		removeLuaSprite('ashuraanim', true)
	end
end

