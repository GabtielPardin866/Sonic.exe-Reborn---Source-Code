function onCreate()
	makeLuaSprite('fuckedbg', 'stage/vista/change/fuckedbg', -683, -399)
	setScrollFactor('fuckedbg', 0.8, 0.8)
	setProperty('fuckedbg.alpha', 0)
	setObjectOrder('fuckedbg', 0)
	addLuaSprite('fuckedbg', false)
	
	makeLuaSprite('fuckedfloor', 'stage/vista/change/fuckedfloor', -683, -455)
	setProperty('fuckedfloor.alpha', 0)
	setObjectOrder('fuckedfloor', 1)
	addLuaSprite('fuckedfloor', false)
	
	makeLuaSprite('fuckedbush', 'stage/vista/change/fuckedbush', -679, -447)
	setProperty('fuckedbush.alpha', 0)
	setObjectOrder('fuckedbush', 3)
	addLuaSprite('fuckedbush', false)

	makeLuaSprite('fuckedflower', 'stage/vista/change/fuckedflower', -683, -419)
	setProperty('fuckedflower.alpha', 0)
	setObjectOrder('fuckedflower', 4)
	addLuaSprite('fuckedflower', false)
	
	makeLuaSprite('fuckedtrees', 'stage/vista/change/fuckedtrees', -714, -431)
	setProperty('fuckedtrees.alpha', 0)
	setObjectOrder('fuckedtrees', 5)
	addLuaSprite('fuckedtrees', false)

	makeAnimatedLuaSprite('amyscared', 'stage/vista/change/amyscared', -720, 190)
	scaleObject('amyscared', 0.7, 0.7)
	addAnimationByPrefix('amyscared', 'anim', 'AmyScared instance', 24, true)
	setProperty('amyscared.alpha', 0)
	setObjectOrder('amyscared', 9)
	addLuaSprite('amyscared', true)
	
	makeAnimatedLuaSprite('knuxscared', 'stage/vista/change/knuxscared', -450, 260)
	scaleObject('knuxscared', 0.7, 0.7)
	addAnimationByPrefix('knuxscared', 'anim', 'KnuxScaredBop instance', 24, true)
	setProperty('knuxscared.alpha', 0)
	setObjectOrder('knuxscared', 10)
	addLuaSprite('knuxscared', true)
	
	makeAnimatedLuaSprite('mightyscared', 'stage/vista/change/mightyscared', -480, 145)
	scaleObject('mightyscared', 0.7, 0.7)
	addAnimationByPrefix('mightyscared', 'anim', 'MightyScaredBop instance', 24, true)
	setProperty('mightyscared.alpha', 0)
	setObjectOrder('mightyscared', 9)
	addLuaSprite('mightyscared', true)

	makeAnimatedLuaSprite('vectorscared', 'stage/vista/change/vectorscared', 1117, 95)
	scaleObject('vectorscared', 0.7, 0.7)
	addAnimationByPrefix('vectorscared', 'anim', 'VectorScaredBop instance', 24, true)
	setProperty('vectorscared.alpha', 0)
	setObjectOrder('vectorscared', 6)
	addLuaSprite('vectorscared', true)
	
	makeAnimatedLuaSprite('espioscared', 'stage/vista/change/espioscared', 1461, 273)
	scaleObject('espioscared', 0.7, 0.7)
	addAnimationByPrefix('espioscared', 'anim', 'EspioScaredBop instance', 24, true)
	setProperty('espioscared.alpha', 0)
	setObjectOrder('espioscared', 10)
	addLuaSprite('espioscared', true)

	makeAnimatedLuaSprite('charmyscared', 'stage/vista/change/charmyscared', 1280, -190)
	scaleObject('charmyscared', 0.7, 0.7)
	addAnimationByPrefix('charmyscared', 'anim', 'CharmyScaredBop instance', 24, true)
	setProperty('charmyscared.alpha', 0)
	setObjectOrder('charmyscared', 20)
	addLuaSprite('charmyscared', true)

	makeAnimatedLuaSprite('tailsanim', 'characters/tails/extras/tailsanim', -460, -220)
	scaleObject('tailsanim', 0.8, 0.8)
	addAnimationByPrefix('tailsanim', 'anim', 'BEASTIFOUNDYOU', 24, false)
	setProperty('tailsanim.alpha', 0)
	setObjectOrder('tailsanim', 12)
	addLuaSprite('tailsanim', false)
	
	makeLuaSprite('vistabg', 'stage/vista/vistabg', -683, -399)
	setScrollFactor('vistabg', 0.8, 0.8)
	setObjectOrder('vistabg', 0)
	addLuaSprite('vistabg', false)
	
	makeLuaSprite('vistafloor', 'stage/vista/vistafloor', -683, -455)
	setObjectOrder('vistafloor', 1)
	addLuaSprite('vistafloor', false)
	
	makeLuaSprite('vistagrass', 'stage/vista/vistagrass', -683, -463)
	setObjectOrder('vistagrass', 2)
	addLuaSprite('vistagrass', false)
	
	makeLuaSprite('vistabush', 'stage/vista/vistabush', -679, -447)
	setObjectOrder('vistabush', 3)
	addLuaSprite('vistabush', false)
	
	makeLuaSprite('vistaflower', 'stage/vista/vistaflower', -683, -419)
	setObjectOrder('vistaflower', 4)
	addLuaSprite('vistaflower', false)
	
	makeLuaSprite('vistatree', 'stage/vista/vistatree', -714, -431)
	setObjectOrder('vistatree', 5)
	addLuaSprite('vistatree', false)

	makeAnimatedLuaSprite('amybop', 'stage/vista/amybop', -323, 405)
	scaleObject('amybop', 0.7, 0.7)
	addAnimationByPrefix('amybop', 'anim', 'AmyBop0', 24, true)
	setObjectOrder('amybop', 20)
	addLuaSprite('amybop', true)
	
	makeAnimatedLuaSprite('knuxbop', 'stage/vista/knuxbop', -639, 273)
	scaleObject('knuxbop', 0.7, 0.7)
	addAnimationByPrefix('knuxbop', 'anim', 'KNUXBOP0', 24, true)
	setObjectOrder('knuxbop', 10)
	addLuaSprite('knuxbop', true)
	
	makeAnimatedLuaSprite('mightybop', 'stage/vista/mightybop', -463, 145)
	scaleObject('mightybop', 0.7, 0.7)
	addAnimationByPrefix('mightybop', 'anim', 'MIGHTYBOP0', 24, true)
	setObjectOrder('mightybop', 9)
	addLuaSprite('mightybop', true)

	makeAnimatedLuaSprite('vectorbop', 'stage/vista/vectorbop', 1217, 45)
	scaleObject('vectorbop', 0.7, 0.7)
	addAnimationByPrefix('vectorbop', 'anim', 'VectorBop0', 24, true)
	setObjectOrder('vectorbop', 9)
	addLuaSprite('vectorbop', true)
	
	makeAnimatedLuaSprite('espiobop', 'stage/vista/espiobop', 1461, 273)
	scaleObject('espiobop', 0.7, 0.7)
	addAnimationByPrefix('espiobop', 'anim', 'EspioBop0', 24, true)
	setObjectOrder('espiobop', 10)
	addLuaSprite('espiobop', true)

	makeAnimatedLuaSprite('charmybop', 'stage/vista/charmybop', 645, -219)
	scaleObject('charmybop', 0.7, 0.7)
	addAnimationByPrefix('charmybop', 'anim', 'CharmyBopLeft0', 24, true)
	setObjectOrder('charmybop', 2)
	addLuaSprite('charmybop', true)

	makeAnimatedLuaSprite('chaotixtransform', 'characters/knuckles/extras/transform', -198, -72)
	scaleObject('chaotixtransform', 0.8, 0.8)
	setObjectOrder('chaotixtransform', 9)
	setProperty('chaotixtransform.alpha', 0)
	addAnimationByPrefix('chaotixtransform', 'anim', 'ChaotixTransform', 24, false)
	addLuaSprite('chaotixtransform', true)

	luaDebugMode = true
end

function onUpdatePost()
	setPropertyFromClass('ClientPrefs', 'camZooms', 0) 
end

function onBeatHit()
	playAnim('amybop', 'anim', true)
	playAnim('knuxbop', 'anim', true)
	playAnim('mightybop', 'anim', true)
	playAnim('vectorbop', 'anim', true)
	playAnim('espiobop', 'anim', true)
	playAnim('charmybop', 'anim', true)
	playAnim('amyscared', 'anim', true)
	playAnim('knuxscared', 'anim', true)
	playAnim('mightyscared', 'anim', true)
	playAnim('vectorscared', 'anim', true)
	playAnim('espioscared', 'anim', true)
	playAnim('charmyscared', 'anim', true)
end

function onStepHit()
	if curStep == 511 then
		doTweenAlpha('hudfade', 'camHUD', 0, 3, 'Linear')
	end
	if curStep == 577 then
		setProperty('dad.alpha', 0)
		setProperty('chaotixtransform.alpha', 1)
		playAnim('chaotixtransform', 'anim', true)
	end
	if curStep == 584 then
		doTweenZoom('game', 'camGame', 0.9, 12, 'Linear')
		setProperty('defaultCamZoom', 0.9)
	end
	if curStep == 703 then
		doTweenAlpha('hudfade', 'camHUD', 1, 0.1, 'Linear')
		setProperty('defaultCamZoom', 0.65)
		setProperty('dad.alpha', 1)
		setProperty('fuckedbg.alpha', 1)
		setProperty('fuckedfloor.alpha', 1)
		setProperty('fuckedbush.alpha', 1)
		setProperty('fuckedflower.alpha', 1)
		setProperty('fuckedtrees.alpha', 1)
		setProperty('chaotixtransform.alpha', 0)
		setProperty('amyscared.alpha', 1)
		setProperty('knuxscared.alpha', 1)
		setProperty('mightyscared.alpha', 1)
		setProperty('vectorscared.alpha', 1)
		setProperty('espioscared.alpha', 1)
		setProperty('charmyscared.alpha', 1)
		removeLuaSprite('vistabg', true)
		removeLuaSprite('vistafloor', true)
		removeLuaSprite('vistagrass', true)
		removeLuaSprite('vistabush', true)
		removeLuaSprite('vistaflower', true)
		removeLuaSprite('vistatree', true)
		removeLuaSprite('amybop', true)
		removeLuaSprite('knuxbop', true)
		removeLuaSprite('mightybop', true)
		removeLuaSprite('vectorbop', true)
		removeLuaSprite('espiobop', true)
		removeLuaSprite('charmybop', true)
		setCharacterX('dad', 110)
		setCharacterY('dad', -40)
		cameraFlash('camHUD', 'ff0000', true)
	end
	if curStep == 2247 then
		setProperty('dad.alpha', 0)
		setProperty('tailsanim.alpha', 1)
		playAnim('tailsanim', 'anim', true)
	end
	if curStep == 2336 then
		setProperty('dad.alpha', 1)
		setProperty('tailsanim.alpha', 0)
		cameraFlash('camHUD', 'ff0000', 1, true)
		debugPrint('amy deleted')
		doTweenAlpha('amyscaredfade', 'amyscared', 0, 0.01, 'Linear')
		debugPrint('knux deleted')
		doTweenAlpha('knuxscaredfade', 'knuxscared', 0, 0.01, 'Linear')
		debugPrint('mighty deleted')
		doTweenAlpha('mightyscaredfade', 'mightyscared', 0, 0.01, 'Linear')
		debugPrint('vector deleted')
		doTweenAlpha('vectorscaredfade', 'vectorscared', 0, 0.01, 'Linear')
		debugPrint('espio deleted')
		doTweenAlpha('espioscaredfade', 'espioscared', 0, 0.01, 'Linear')
		debugPrint('charmy deleted')
		doTweenAlpha('charmyscaredfade', 'charmyscared', 0, 0.01, 'Linear')
	end
	if curStep == 2980 then
		debugPrint('bush deleted')
		removeLuaSprite('fuckedbush', true)
	end
	if curStep == 3180 then
		debugPrint('flower deleted')
		removeLuaSprite('fuckedflower', true)
	end
	if curStep == 3280 then
		debugPrint('bg deleted')
		removeLuaSprite('fuckedbg', true)
	end
	if curStep == 3380 then
		debugPrint('tree deleted')
		removeLuaSprite('fuckedtrees', true)
	end
	if curStep == 3666 then
		debugPrint('floor deleted')
		debugPrint('girlfriend deleted')
		debugPrint('Beast Rejected')
		debugPrint('boyfriend.xml deleted')
		removeLuaSprite('fuckedfloor', true)
		setProperty('boyfriend.alpha', 0)
		setProperty('gf.alpha', 0)
		setProperty('dad.alpha', 0)
	end
	if curStep == 3720 then
		doTweenAlpha('hud1', 'camHUD', 0, 1.2, 'Linear')
	end
end