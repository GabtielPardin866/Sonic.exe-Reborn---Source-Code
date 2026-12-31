function onCreatePost()
	-- Variable settings for the title card
	TitleCardType = 'Sonic 2' -- the type of title card you want, the current options are 'Sonic 1', 'Sonic 2', 'Sonic 3'.
	TheCustomZoneName = '0N3 l1F3' -- custom zone name text.
	CustomZoneName = true -- set to true if you want a custom zone name, otherwise it will use the song name.
	ZoneFont = 'sonic-2-title-card-font.ttf' -- the font used for the zone name, the current options are 'Needlemouse-Serif.ttf' (S1), 'Gaslight.ttf' (S2), 'Andes.ttf' (S3&K), or any font in your fonts folder.
	barname = 'FNF PE' -- the text on the red bar you want displayed, the options are: 'S3', 'SK', 'S3&K', 'FNF', 'FNF no line', 'full FNF', 'PE', 'FNF PE', 'FNF & PE', 'FNF + PE', 'Blank'. (Only for Sonic 3 title cards.)
	actnum = '1' -- the act number you want displayed, the options are: '1', '2', '1 no act text', '2 no act text'. If you are using Sonic 2 title cards, it can be whatever you want. If you are using Sonic 1 title cards, the options are: '1', '2', '3', '1 no act text', '2 no act text', '3 no act text'.
	zone = '' -- the text that says "ZONE", you can change it to whatever you want or leave it blank if you do not want anything to show there.
	backcolor = 'Sonic' -- changes the color of the back sprite to blue if you chose 'Sonic' or green if you chose 'Knuckles'. (Only for Sonic 2 title cards.)
	ballcolor = 'FF0000' -- changes the color of the ball thingy, default is '9090FC' which is the color Sonic 1 uses. (Only for Sonic 1 title cards.)
end

local allowCountdown = false

function onStartCountdown()
	if not allowCountdown then
		runTimer('startText', 0.1, 1)
		runTimer('countdown', 3, 1)
		allowCountdown = true
		return Function_Stop
	end
	return Function_Continue
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'startText' then
		createTitleCard()
	elseif tag == 'appear' then
		playIntroTweens()
	elseif tag == 'fadeout' then
		fadeBlackOut()
	elseif tag == 'flyoff' then
		flyOffTitleCard()
	elseif tag == 'flyoffred' then
		flyOffRedBar()
	elseif tag == 'flyoffs2text' then
		flyOffSonic2Text()
	elseif tag == 'cleanup' then
		cleanupTitleCard()
	elseif tag == 'countdown' then
		startCountdown()
	end
end

function createTitleCard()
	if TitleCardType == 'Sonic 1' then
		createSonic1Card()
	elseif TitleCardType == 'Sonic 2' then
		createSonic2Card()
	elseif TitleCardType == 'Sonic 3' then
		createSonic3Card()
	else
		createSonic1Card()
	end
end

function createSonic1Card()
	makeLuaSprite('bar', 'S1 Title Card/ballthing', 2700, 150)
	setProperty('bar.color', getColorFromHex(ballcolor))
	setObjectCamera('bar', 'hud')
	setProperty('bar.antialiasing', false)
	scaleObject('bar', 5, 5)

	makeLuaSprite('act', 'S1 Title Card/Act' .. actnum, 2750, 275)
	setProperty('act.antialiasing', false)
	scaleObject('act', 5, 5)
	setObjectCamera('act', 'hud')

	createTitleText('text', CustomZoneName and TheCustomZoneName or songName, -2400, 200, 50)
	createTitleText('zone', zone, -2200, 275, 50)

	makeLuaSprite('black', 'black', 0, 0)
	setObjectCamera('black', 'hud')
	addLuaSprite('black', true)

	addLuaSprite('bar', true)
	addLuaText('text')
	addLuaText('zone')
	addLuaSprite('act', true)

	runTimer('appear', 0.3, 1)
	runTimer('fadeout', 2, 1)
	runTimer('flyoff', 3, 1)
	runTimer('cleanup', 4, 1)
end

function createSonic2Card()
	makeLuaSprite('bar', 'S2 Title Card/Side', 0, -1000)
	setObjectCamera('bar', 'hud')
	setProperty('bar.antialiasing', false)
	scaleObject('bar', 3, 3)

	makeLuaSprite('black', 'black', 0, 0)
	setObjectCamera('black', 'hud')
	setProperty('black.antialiasing', false)
	addLuaSprite('black', true)

	if backcolor == 'Knuckles' then
		makeLuaSprite('blackb', 'S2 Title Card/BackK', 0, -1000)
	else
		makeLuaSprite('blackb', 'S2 Title Card/Back', 0, -1000)
	end
	setObjectCamera('blackb', 'hud')
	scaleObject('blackb', 3, 3)
	addLuaSprite('blackb', true)

	makeLuaSprite('blacky', 'S2 Title Card/Bottom', 2200, 540)
	setObjectCamera('blacky', 'hud')
	scaleObject('blacky', 3, 3)
	setProperty('blacky.antialiasing', false)
	addLuaSprite('blacky', true)

	addLuaSprite('bar', true)

	createTitleText('text', CustomZoneName and TheCustomZoneName or songName, 2200, 150, 50)
	createTitleText('zone', zone, 2200, 250, 50)

	makeLuaText('act', actnum, 2000, 2200, 250)
	setTextColor('act', '0xFFf6ff00')
	if ZoneFont == 'Needlemouse-Serif.ttf' then
		setTextFont('act', 'Gaslight.ttf')
		setProperty('act.antialiasing', false)
	else
		setTextFont('act', ZoneFont)
	end
	setTextSize('act', 200)
	setTextBorder('act', 0)
	addLuaText('text')
	addLuaText('zone')
	addLuaText('act')

	runTimer('appear', 0.3, 1)
	runTimer('fadeout', 2, 1)
	runTimer('flyoff', 3, 1)
	runTimer('flyoffs2text', 4, 1)
	runTimer('flyoffred', 2.5, 1)
	runTimer('cleanup', 5, 1)
end

function createSonic3Card()
	makeLuaSprite('bar', 'S3 Title Card/' .. barname .. ' Redbar', 100, -1000)
	setObjectCamera('bar', 'hud')
	setProperty('bar.antialiasing', false)
	scaleObject('bar', 3, 3)

	makeLuaSprite('black', 'black', 0, 0)
	setObjectCamera('black', 'hud')
	addLuaSprite('black', true)

	createTitleText('text', CustomZoneName and TheCustomZoneName or songName, 2200, 250, 50)
	createTitleText('zone', zone, 2200, 350, 50)

	makeLuaSprite('act', 'S3 Title Card/Act' .. actnum, 2200, 500)
	setProperty('act.antialiasing', false)
	scaleObject('act', 4, 4)
	setObjectCamera('act', 'hud')

	addLuaSprite('bar', true)
	addLuaText('text')
	addLuaText('zone')
	addLuaSprite('act', true)

	runTimer('appear', 0.3, 1)
	runTimer('fadeout', 2, 1)
	runTimer('flyoff', 3, 1)
	runTimer('cleanup', 4.2, 1)
end

function createTitleText(tag, textValue, x, y, size)
	makeLuaText(tag, textValue, 1500, x, y)
	setTextBorder(tag, 200)
	setTextFont(tag, ZoneFont)
	if ZoneFont == 'Needlemouse-Serif.ttf' then
		setTextSize(tag, size)
		setProperty(tag .. '.antialiasing', false)
	else
		setTextSize(tag, 130)
	end
end

function playIntroTweens()
	if TitleCardType == 'Sonic 3' then
		doTweenY('bartween', 'bar', -100, 1.2, 'circInOut')
		doTweenX('texttween', 'text', -400, 1.2, 'circInOut')
		doTweenX('zonetween', 'zone', -200, 1.2, 'circInOut')
		doTweenX('acttween', 'act', 800, 1.2, 'circInOut')
	elseif TitleCardType == 'Sonic 2' then
		doTweenY('blacktween', 'blackb', 0, 0.5, 'circInOut')
		doTweenY('bartween', 'bar', 0, 1.2, 'circInOut')
		doTweenX('yellotween', 'blacky', 200, 1.2, 'circInOut')
		doTweenX('texttween', 'text', -200, 1.2, 'circInOut')
		doTweenX('zonetween', 'zone', 0, 1.2, 'circInOut')
		doTweenX('acttween', 'act', 150, 1.2, 'circInOut')
	else
		doTweenX('bartween', 'bar', 700, 0.5, 'circInOut')
		doTweenX('texttween', 'text', 0, 0.75, 'circInOut')
		doTweenX('zonetween', 'zone', 0, 1, 'circInOut')
		doTweenX('acttween', 'act', 750, 1.25, 'circInOut')
	end
end

function fadeBlackOut()
	doTweenAlpha('blackfade', 'black', 0, 0.5, 'circInOut')
end

function flyOffTitleCard()
	if TitleCardType == 'Sonic 3' then
		doTweenY('bartween', 'bar', -1000, 1.2, 'circInOut')
		doTweenX('texttween', 'text', 2200, 1.2, 'circInOut')
		doTweenX('zonetween', 'zone', 2200, 1.2, 'circInOut')
		doTweenX('acttween', 'act', 2200, 1.2, 'circInOut')
	elseif TitleCardType == 'Sonic 2' then
		doTweenX('yellotween', 'blacky', 2200, 1.2, 'circInOut')
		doTweenY('blacktween', 'blackb', -1000, 0.5, 'circInOut')
	else
		doTweenX('bartween', 'bar', 2700, 1, 'circInOut')
		doTweenX('texttween', 'text', -2200, 1, 'circInOut')
		doTweenX('zonetween', 'zone', -2200, 1, 'circInOut')
		doTweenX('acttween', 'act', 2700, 1, 'circInOut')
	end
end

function flyOffRedBar()
	doTweenY('bartween', 'bar', -1000, 1.2, 'circInOut')
end

function flyOffSonic2Text()
	doTweenX('texttween', 'text', 2200, 1.2, 'circInOut')
	doTweenX('zonetween', 'zone', -2200, 1.2, 'circInOut')
	doTweenX('acttween', 'act', -2200, 1.2, 'circInOut')
end

function cleanupTitleCard()
	removeLuaSprite('act')
	removeLuaSprite('bar')
	removeLuaText('zone')
	removeLuaText('text')
	removeLuaSprite('black')
	removeLuaSprite('blackb')
	removeLuaSprite('blacky')
	removeLuaText('act')
end