-- Milk easter egg: a tiny low-res fish hides in the river behind the characters.
-- Click it: the fish sound plays, 3 seconds later the song pauses, the screen gets darker and
-- Stanley's line plays (sounds/stanley.ogg). When he mentions it, the poster (images/idk/image.png)
-- scrolls from the top to the bottom of the screen. 2 seconds after he stops, the song goes on.
-- Only once per song.

local FISH_X = 1800            -- world position (stage art), in the purple river between the flowers
local FISH_Y = 215
local FISH_SCALE = 1.7
local CLICK_MARGIN = 15       -- extra clickable area around it

local PAUSE_DELAY = 3         -- seconds between the click and the pause
local LINE_SOUND = 'stanley'  -- sounds/stanley.ogg
local LINE_LENGTH = 7.1       -- seconds: how long his line is (stanley.ogg = 7.1 s)
local MENTION_TIME = 5.0      -- seconds into the line when he mentions it: the poster starts scrolling (3rd phrase)
local POSTER_SCROLL = 3       -- seconds the poster takes from the top to the bottom
local POSTER_WIDTH = 0.9      -- how much of the window's width the poster takes
local RESUME_DELAY = 2        -- seconds after the line before the song goes on
local DARKNESS = 0.55

local areaX, areaY, areaW, areaH = 0, 0, 1280, 720 -- part of camOther that is really on screen

local found = false
local timer = -1

function onCreatePost()
	makeLuaSprite('milkFish', 'milk/fish', FISH_X, FISH_Y)
	scaleObject('milkFish', FISH_SCALE, FISH_SCALE)
	setProperty('milkFish.antialiasing', false) -- keep it ugly
	addLuaSprite('milkFish', false)              -- behind the characters

	precacheSound('fish')
	if checkFileExists('sounds/' .. LINE_SOUND .. '.ogg') then precacheSound(LINE_SOUND) end
	setPropertyFromClass('flixel.FlxG', 'mouse.visible', true)
end

function onDestroy()
	setPropertyFromClass('flixel.FlxG', 'mouse.visible', false)
end

-- 4-3_Aspect.lua resizes the screen, so FlxG.mouse no longer matches what is drawn: ask the camera's canvas instead
function mouseOnFish()
	return runHaxeCode([[
		var fish = game.getLuaObject('milkFish');
		var cam = game.camGame;
		var mx = cam.canvas.mouseX + cam.scroll.x * fish.scrollFactor.x;
		var my = cam.canvas.mouseY + cam.scroll.y * fish.scrollFactor.y;
		return mx >= fish.x - ]] .. CLICK_MARGIN .. [[ && mx <= fish.x + fish.width + ]] .. CLICK_MARGIN .. [[
			&& my >= fish.y - ]] .. CLICK_MARGIN .. [[ && my <= fish.y + fish.height + ]] .. CLICK_MARGIN .. [[;
	]])
end

-- same reason: screenWidth is not the visible width here
function readVisibleArea()
	addHaxeLibrary('Point', 'openfl.geom')
	local function corner(x, y, axis)
		return runHaxeCode('return game.camOther.canvas.globalToLocal(new Point(' .. x .. ', ' .. y .. ')).' .. axis .. ';')
	end
	areaX = corner(0, 0, 'x')
	areaY = corner(0, 0, 'y')
	areaW = corner('FlxG.stage.stageWidth', 0, 'x') - areaX
	areaH = corner(0, 'FlxG.stage.stageHeight', 'y') - areaY
end

function onUpdatePost(elapsed)
	if found or getProperty('paused') then return end
	if mouseClicked('left') and mouseOnFish() then
		found = true
		playSound('fish', 1)
		runTimer('stanleyPause', PAUSE_DELAY)
	end
end

function onTimerCompleted(tag)
	if tag == 'stanleyPause' then
		openCustomSubstate('stanleyFish', true)
	end
end

function onCustomSubstateCreate(name)
	if name ~= 'stanleyFish' then return end
	timer = 0
	readVisibleArea()

	makeLuaSprite('stanleyDark', '', -1500, -1500)
	makeGraphic('stanleyDark', 5000, 4000, '000000')
	setObjectCamera('stanleyDark', 'other')
	setProperty('stanleyDark.alpha', 0)
	addLuaSprite('stanleyDark', true)

	makeLuaSprite('stanleyPoster', 'idk/image', -2000, 0)
	local scale = areaW * POSTER_WIDTH / getProperty('stanleyPoster.width')
	scaleObject('stanleyPoster', scale, scale)
	setObjectCamera('stanleyPoster', 'other')
	setProperty('stanleyPoster.x', areaX + (areaW - getProperty('stanleyPoster.width')) / 2)
	setProperty('stanleyPoster.y', areaY - getProperty('stanleyPoster.height'))
	setProperty('stanleyPoster.visible', false)
	addLuaSprite('stanleyPoster', true)

	if checkFileExists('sounds/' .. LINE_SOUND .. '.ogg') then playSound(LINE_SOUND, 1, 'stanleyLine') end
end

-- the song (and its tweens/timers) is frozen here, so everything is moved by hand
function onCustomSubstateUpdate(name, elapsed)
	if name ~= 'stanleyFish' or timer < 0 then return end
	timer = timer + elapsed

	setProperty('stanleyDark.alpha', math.min(DARKNESS, timer / 0.4 * DARKNESS))

	local t = (timer - MENTION_TIME) / POSTER_SCROLL
	if t >= 0 and t <= 1 then
		local h = getProperty('stanleyPoster.height')
		setProperty('stanleyPoster.visible', true)
		setProperty('stanleyPoster.y', areaY - h + (areaH + h) * t)
	elseif t > 1 then
		setProperty('stanleyPoster.visible', false)
	end

	if timer >= LINE_LENGTH + RESUME_DELAY then
		timer = -1
		removeLuaSprite('stanleyDark', true)
		removeLuaSprite('stanleyPoster', true)
		closeCustomSubstate()
	end
end
