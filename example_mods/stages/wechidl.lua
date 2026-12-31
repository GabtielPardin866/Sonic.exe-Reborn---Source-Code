local ogZoom
local revealed = false
function onCreate()

	makeLuaSprite('bg1', 'horizon/bgpart1', -500, -600)
	makeLuaSprite('bg2', 'horizon/bgpart2', -500, -600)
	makeLuaSprite('bg3', 'horizon/bgpart3', -500, -600)
	makeLuaSprite('bg4', 'horizon/bgpart4', -500, -600)
	makeLuaSprite('ground', 'horizon/midground', -500, -555) -- minus 244 x, 
	makeLuaSprite('fg1', 'horizon/fgpart1', -500, -555)
	makeLuaSprite('fg2', 'horizon/fgpart2', -500, -555)
	makeLuaSprite('fg3', 'horizon/fgpart3', -655, -600) -- og x is -500
	makeLuaSprite('fg4', 'horizon/fgpart4', -655, -600)
	makeLuaSprite('spookbg1', 'horizon/spooky/spookyp1', -500, -600)
	makeLuaSprite('spookbg2', 'horizon/spooky/spookyp2', -500, -600)
	makeLuaSprite('spookbg3', 'horizon/spooky/spookyp3', -500, -600)
	makeLuaSprite('spookbg4', 'horizon/spooky/spookyp4', -500, -600)
	makeLuaSprite('spookground', 'horizon/spooky/spookyfloor', -500, -555)
	makeLuaSprite('spookfg1', 'horizon/spooky/spookyfg1', -655, -600)
	makeLuaSprite('spookfg2', 'horizon/spooky/spookyfg2', -655, -600)

	scaleObject('bg1', 1.4, 1.4)
	scaleObject('bg2', 1.4, 1.4)
	scaleObject('bg3', 1.4, 1.4)
	scaleObject('bg4', 1.4, 1.4)
	scaleObject('ground', 1.4, 1.4)
	scaleObject('fg1', 1.4, 1.4)
	scaleObject('fg2', 1.4, 1.4)
	scaleObject('fg3', 1.4, 1.4)
	scaleObject('fg4', 1.4, 1.4)
	scaleObject('spookbg1', 1.4, 1.6)
	scaleObject('spookbg2', 1.4, 1.6)
	scaleObject('spookbg3', 2.9, 2.9)
	scaleObject('spookbg4', 1.4, 1.4)
	scaleObject('spookground', 1.4, 1.4)
	scaleObject('spookfg1', 2.9, 2.9)
	scaleObject('spookfg2', 1.4, 1.4)

	setProperty('overlay.alpha', 0)
	setProperty('spookbg1.alpha', 0)
	setProperty('spookbg2.alpha', 0)
	setProperty('spookbg3.alpha', 0)
	setProperty('spookbg4.alpha', 0)
	setProperty('spookground.alpha', 0)
	setProperty('spookfg1.alpha', 0)
	setProperty('spookfg2.alpha', 0)

	setBlendMode('overlay', 'add')

	setScrollFactor('bg1', 0.6, 0.4)
	setScrollFactor('bg2', 0.7, 0.5)
	setScrollFactor('bg3', 0.8, 0.6)
	setScrollFactor('bg4', 0.9, 0.9)
	setScrollFactor('fg3', 0.8, 1.7)
	setScrollFactor('fg4', 0.5, 1.7)
	setScrollFactor('spookbg1', 0.6, 0.4)
	setScrollFactor('spookbg2', 0.7, 0.5)
	setScrollFactor('spookbg3', 0.8, 0.6)
	setScrollFactor('spookbg4', 0.9, 0.9)
	setScrollFactor('spookfg1', 0.8, 1.7)
	setScrollFactor('spookfg2', 0.5, 1.7)

	addLuaSprite('bg1', false)
	addLuaSprite('bg2', false)
	addLuaSprite('bg3', false)
	addLuaSprite('bg4', false)
	addLuaSprite('ground', false)
	addLuaSprite('spookbg1', false)
	addLuaSprite('spookbg2', false)
	addLuaSprite('spookbg3', false)
	addLuaSprite('spookbg4', false)
	addLuaSprite('spookground', false)
	addLuaSprite('fg1', false)
	addLuaSprite('fg2', false)
	addLuaSprite('fg3', true)
	addLuaSprite('fg4', true)
	addLuaSprite('spookfg1', true)
	addLuaSprite('spookfg2', true)
end

function onCreatePost()
	ogZoom = getProperty('camGame.zoom')
end

function onStepHit()
	if curStep == 726 then
		doTweenAlpha('hudFade', 'camHUD', 0, 1.15, 'sineOut')
		doTweenColor('bgfade1', 'bg1', '000000', 1.15, 'sineOut')
		doTweenColor('bgfade2', 'bg2', '000000', 1.15, 'sineOut')
		doTweenColor('bgfade3', 'bg3', '000000', 1.15, 'sineOut')
		doTweenColor('bgfade4', 'bg4', '000000', 1.15, 'sineOut')
		doTweenColor('bgfade5', 'ground', '000000', 1.15, 'sineOut')
		doTweenColor('bgfade6', 'fg1', '000000', 1.15, 'sineOut')
		doTweenColor('bgfade7', 'fg2', '000000', 1.15, 'sineOut')
		doTweenAlpha('fgFade1', 'fg3', 0, 1.15, 'sineOut')
		doTweenAlpha('fgFade2', 'fg4', 0, 1.15, 'sineOut')
		doTweenColor('dadFade', 'dadGroup', '000000', 1.15, 'sineOut')
		doTweenColor('bfFade', 'boyfriendGroup', '000000', 1.15, 'sineOut')
	end
	if curStep == 726 then
		doTweenColor('dadAppear', 'dadGroup', 'FFFFFF', 9, 'sineInOut')
	end
	if curStep == 726 then
		--doTweenAlpha('shineAppear', 'overlay', 0.45, 8.5, 'sineInOut')
	end
	if curStep == 767 then
		doTweenAlpha('hudAppear', 'camHUD', 1, 0.4, 'sineOut')
		doTweenAlpha('bgappear1', 'spookbg1', 1, 0.4, 'sineOut')
		doTweenAlpha('bgappear2', 'spookbg2', 1, 0.4, 'sineOut')
		doTweenAlpha('bgappear3', 'spookbg3', 1, 0.4, 'sineOut')
		doTweenAlpha('bgappear4', 'spookbg4', 1, 0.4, 'sineOut')
		doTweenAlpha('bgappear5', 'spookground', 1, 0.4, 'sineOut')
		doTweenAlpha('fgAppear1', 'spookfg1', 1, 0.4, 'sineOut')
		doTweenAlpha('fgAppear2', 'spookfg2', 1, 0.4, 'sineOut')
		doTweenColor('bfAppear', 'boyfriendGroup', 'FFFFFF', 0.4, 'sineOut')
		revealed = true
	end
end

function onTweenCompleted(tag)
	if tag == 'uhoh!' then
		setProperty('defaultCamZoom', 0.68)
	end
	if tag == 'bgfade1' then
		removeLuaSprite('bg1', true)
		removeLuaSprite('bg2', true)
		removeLuaSprite('bg3', true)
		removeLuaSprite('bg4', true)
		removeLuaSprite('ground', true)
		removeLuaSprite('fg1', true)
		removeLuaSprite('fg2', true)
		removeLuaSprite('fg3', true)
		removeLuaSprite('fg4', true)
	end
	if name == 'duetzoom' then
		setProperty("defaultCamZoom", getProperty('camGame.zoom')) 
	end
end