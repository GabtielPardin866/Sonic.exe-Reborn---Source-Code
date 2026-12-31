-- uwu

local needleoffset = -823;
local healthforpos = 123;
--local credits = getTextFromFile('data/'.. songPath ..'/credits.txt');
local baldiratName = "?";
--local ratingpercent = math.floor(rating * 100);

function onCreatePost()
	local health = getProperty('health');

	-- clock stuff

	if songName == 'Detention' then
		setProperty('timeTxt.visible', true);
		setTextFont("timeTxt", "COMIC.ttf");
		setTextBorder("timeTxt", 0, "FF0000");
		setTextColor("timeTxt", "FF0000");
		setTextSize("timeTxt", 40);
	else
		setProperty('timeTxt.visible', false);

		if songName == 'Negligence' then
			makeLuaSprite('clockHand', 'misc/clockhandfg', 577, 55);
			makeLuaSprite('clockBG', 'misc/clockbgfg', 570, 0);
		else
			makeLuaSprite('clockHand', 'misc/clockhand', 577, 55);
			makeLuaSprite('clockBG', 'misc/clockbg', 570, 0);
		end

		setObjectCamera("clockHand", 'hud');
		setProperty("clockHand.antialiasing", false);
		setObjectCamera("clockBG", 'hud');
		setProperty("clockBG.antialiasing", false);
		addLuaSprite("clockBG", true);
		addLuaSprite("clockHand", true);

		rotationAngle = -90;
		setProperty("clockHand.angle", rotationAngle);
	end

	-- health-o-meter stuff

	if songName == 'Negligence' then
		makeLuaSprite('hFrame', 'misc/healthometerframefg', 380, 570);
		makeLuaSprite('hNeedle', 'misc/healthometerneedlefg', 780, 610);
		makeLuaSprite('hSheet', 'misc/healthometersheetfg', 380, 570);
	else
		makeLuaSprite('hFrame', 'misc/healthometerframe', 380, 570);
		makeLuaSprite('hNeedle', 'misc/healthometerneedle', 780, 610);
		makeLuaSprite('hSheet', 'misc/healthometersheet', 380, 570);
	end

	scaleObject("hFrame", 1.75, 1.75);
	setObjectCamera("hFrame", 'hud');
	setProperty("hFrame.antialiasing", false);
	scaleObject("hSheet", 1.75, 1.75);
	setObjectCamera("hSheet", 'hud');
	setProperty("hSheet.antialiasing", false);
	scaleObject("hNeedle", 1.5, 1.5);
	setObjectCamera("hNeedle", 'hud');
	setProperty("hNeedle.antialiasing", false);
	addLuaSprite("hSheet", true);
	addLuaSprite("hNeedle", true);
	addLuaSprite("hFrame", true);
	setProperty("botplayTxt.y", 125);
	setTextFont('scoreTxt', 'COMIC.ttf');
	setTextFont('botplayTxt', 'COMIC.ttf');
	setProperty("scoreTxt.antialiasing", false);
	setProperty("botplayTxt.antialiasing", false);

	--clipboard stuff

	if songName == 'Negligence' then
		makeLuaSprite('clipboard', 'misc/clipboardartistfg', 475, -200);
	else
		makeLuaSprite('clipboard', 'misc/clipboardartist', 475, -200);
	end

	scaleObject("clipboard", 2.5, 2.5);
	setProperty("clipboard.antialiasing", false);
	makeLuaText("creditstext", credits, 200, 540, 0);
	setTextFont("creditstext", "COMIC.ttf");
	setTextBorder("creditstext", 1, "000000");
	setTextColor("creditstext", "000000");
	setProperty("creditstext.antialiasing", false);
	setTextSize("creditstext", 24);
	addLuaSprite("clipboard", true);
	addLuaText("creditstext");
	setObjectCamera("clipboard", 'hud');

	--hiding stuff
	setProperty('timeBar.visible', false);
	setProperty('timeBarBG.visible', false);
	setProperty('healthBar.alpha', 0);
	setProperty('healthBarBG.alpha', 0);
	--setProperty('iconP1.alpha', 0);
	--setProperty('iconP2.alpha', 0);

	-- notes antialiasing stuff xd

	for i = 0, getProperty('unspawnNotes.length') -1 do
		setPropertyFromGroup('unspawnNotes', i, 'antialiasing', false);
	end

	for i = 0, getProperty('strumLineNotes.length') -1 do
		setPropertyFromGroup('strumLineNotes', i, 'antialiasing', false);
	end

	if botPlay then
		setProperty('scoreTxt.visible', false);

		if downscroll and not middlescroll then
			setProperty("botplayTxt.y", getProperty('botplayTxt.y') - 10);
			setProperty("hFrame.y", getProperty('hFrame.y') - 570);
			setProperty("hSheet.y", getProperty('hSheet.y') - 570);
			setProperty("hNeedle.y", getProperty('hNeedle.y') - 570);
			setProperty("clockHand.y", getProperty('clockHand.y') + 600);
			setProperty("clockBG.y", getProperty('clockBG.y') + 600);
		end
		if middlescroll and not downscroll then
			setProperty("botplayTxt.y", getProperty('botplayTxt.y') + 50);
			setProperty("clockHand.x", getProperty('clockHand.x') - 350);
			setProperty("clockHand.y", getProperty('clockHand.y') + 550);
			setProperty("clockBG.x", getProperty('clockBG.x') - 350);
			setProperty("clockBG.y", getProperty('clockBG.y') + 550);
		end
		if downscroll and middlescroll then
			setProperty("botplayTxt.y", getProperty('botplayTxt.y') - 10);
			setProperty("hFrame.y", getProperty('hFrame.y') - 570);
			setProperty("hSheet.y", getProperty('hSheet.y') - 570);
			setProperty("hNeedle.y", getProperty('hNeedle.y') - 570);
			setProperty("clockHand.x", getProperty('clockHand.x') - 350);
			setProperty("clockBG.x", getProperty('clockBG.x') - 350);
		end
	else
		if downscroll and not middlescroll then
			setProperty("hFrame.y", getProperty('hFrame.y') - 570);
			setProperty("hSheet.y", getProperty('hSheet.y') - 570);
			setProperty("hNeedle.y", getProperty('hNeedle.y') - 570);
			setProperty("clockHand.y", getProperty('clockHand.y') + 600);
			setProperty("clockBG.y", getProperty('clockBG.y') + 600);
			setProperty("timeTxt.y", getProperty('timeTxt.y') - 100);
		end
		if middlescroll and not downscroll then
			setProperty("clockHand.x", getProperty('clockHand.x') - 350);
			setProperty("clockHand.y", getProperty('clockHand.y') + 550);
			setProperty("clockBG.x", getProperty('clockBG.x') - 350);
			setProperty("clockBG.y", getProperty('clockBG.y') + 550);
		end
		if downscroll and middlescroll then
			setProperty("hFrame.y", getProperty('hFrame.y') - 570);
			setProperty("hSheet.y", getProperty('hSheet.y') - 570);
			setProperty("hNeedle.y", getProperty('hNeedle.y') - 570);
			setProperty("clockHand.x", getProperty('clockHand.x') - 350);
			setProperty("clockBG.x", getProperty('clockBG.x') - 350);
		end
	end
end

function onUpdate()
	ratingpercent = math.floor(rating * 100);

	if inGameOver == false then
		doTweenX("hNeedleX", "hNeedle", actualhealthpos, 1, "circOut");
		health = getHealth();
		mathforpos = health * 195 + needleoffset;
		actualhealthpos = mathforpos - mathforpos * 2;
		detentiontime = getProperty("timeTxt.text");

		setTextString("detentiontext", detentiontime);
		setProperty("creditstext.y", getProperty("clipboard.y") + 25);
		setProperty("creditstext.alpha", getProperty("clipboard.alpha"));
	end

	if getSongPosition() == 0 or getSongPosition() > 0 then
		rotationAngle = -90 + (getSongPosition() / songLength) * 360;
		setProperty("clockHand.angle", rotationAngle);
		--debugPrint(rotationAngle);
	end

	--if ratingName == '?' then
	--	setTextString('scoreTxt', "<< YTP'S: 0 // Wrong Answers: 0 // Grade: ? >>")
	--else
	--	setTextString('scoreTxt', "<< YTP'S: " .. score .. " // Wrong Answers: " .. misses .. " // Grade: " .. round(rating * 100, 2) .. "% [" .. ratingName .. "] - " .. ratingFC .. " >>") --rating * 100
	--end

	if ratingpercent == 100 then
		baldiratName = "FANTASTIC!!";
	elseif ratingpercent < 100 and ratingpercent > 90 then
		baldiratName = "A+";
	elseif ratingpercent < 90 and ratingpercent > 80 then
		baldiratName = "A";
	elseif ratingpercent < 80 and ratingpercent > 70 then
		baldiratName = "B";
	elseif ratingpercent < 70 and ratingpercent > 60 then
		baldiratName = "C";
	elseif ratingpercent < 60 and ratingpercent > 50 then
		baldiratName = "D";
	elseif ratingpercent < 50 and ratingpercent > 1 then
		baldiratName = "I HEAR MUSIC THAT BAD.";
	elseif ratingpercent == 0 then
		baldiratName = "?";
	end
end

function onSongStart()
	doTweenY("clipboardytween", "clipboard", 0, 1.0, "circOut");
end


function onDestroy()
	if shadersEnabled then
		runHaxeCode([[
			FlxG.game.setFilters([]);
		]])
	end
end


function onTweenCompleted(clipboardytween)
	runTimer("byebyenow", 1.5, 1);
end

--[[
function onTweenCompleted(clipboardyintween)
	removeLuaSprite("clipboard", true);
	removeLuaSprite("creditstext", true);
end
--]]

function onTimerCompleted(byebyenow)
	doTweenY("clipboardyintween", "clipboard", -200, 1.0, "circIn");
	doTweenAlpha("clipboardalphatween", "clipboard", 0, 1, "linear"); 
end

function onUpdatePost(elapsed)
		setProperty('iconP1.x', 900);
		setProperty('iconP2.x', 250);
end

function round(x, n)
	if botPlay or practice or hideHud then
		return;
	end

	n = math.pow(10, n or 0);
	x = x * n;

	if x >= 0 then
		x = math.floor(x + 0.5);
	else
		x = math.ceil(x - 0.5);
	end

	return x / n;
end