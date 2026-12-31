-- credits to exe the last round team

local texture = 'noteSplashes-baldiexe'; --image path goes here

function onCreate()
	setProperty('grpNoteSplashes.visible', false);

	precacheImage(texture);
end

function onStartCountdown()
	makeAnimatedLuaSprite('splashLeft', texture);
	makeAnimatedLuaSprite('splashDown', texture);
	makeAnimatedLuaSprite('splashUp', texture);
	makeAnimatedLuaSprite('splashRight', texture);

	for i = 1, 3 do
		addAnimationByPrefix('splashLeft', 'splash' ..i, 'note blood purple ' ..i, 20, false);
		addAnimationByPrefix('splashDown', 'splash' ..i, 'note blood blue ' ..i, 20, false);
		addAnimationByPrefix('splashUp', 'splash' ..i, 'note blood green ' ..i, 20, false);
		addAnimationByPrefix('splashRight', 'splash' ..i, 'note blood red ' ..i, 20, false);
	end

	setObjectCamera('splashLeft', 'camHUD');
	setObjectCamera('splashDown', 'camHUD');
	setObjectCamera('splashUp', 'camHUD');
	setObjectCamera('splashRight', 'camHUD');

	setProperty('splashLeft.visible', false);
	setProperty('splashDown.visible', false);
	setProperty('splashUp.visible', false);
	setProperty('splashRight.visible', false);

	addLuaSprite('splashLeft', true);
	addLuaSprite('splashDown', true);
	addLuaSprite('splashUp', true);
	addLuaSprite('splashRight', true);
	return Function_Continue;
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
	strumTime = getPropertyFromGroup('notes', id, 'strumTime');
	local rating = getRating(strumTime - getSongPosition() + getPropertyFromClass('ClientPrefs', 'ratingOffset'), noteType);
	rate = rating;

	if rate == 'sick' and getPropertyFromClass('ClientPrefs', 'noteSplashes') then
		if noteData == 0 and not isSustainNote then
			setProperty('splashLeft.x', getPropertyFromGroup('playerStrums', 0, 'x') - 60);
			setProperty('splashLeft.y', getPropertyFromGroup('playerStrums', 0, 'y') - 80);
			setProperty('splashLeft.visible', true);
			setProperty('splashLeft.antialiasing', false);
			objectPlayAnimation('splashLeft', 'splash'.. getRandomInt(1, 3), true);
			setProperty('splashLeft.animation.curAnim.frameRate', 16 + getRandomInt(0, 4));
		end
		if noteData == 1 and not isSustainNote then
			setProperty('splashDown.x', getPropertyFromGroup('playerStrums', 1, 'x') - 60);
			setProperty('splashDown.y', getPropertyFromGroup('playerStrums', 1, 'y') - 80);
			setProperty('splashDown.visible', true);
			setProperty('splashDown.antialiasing', false);
			objectPlayAnimation('splashDown', 'splash'.. getRandomInt(1, 3), true);
			setProperty('splashDown.animation.curAnim.frameRate', 16 + getRandomInt(0, 4));
		end
		if noteData == 2 and not isSustainNote then
			setProperty('splashUp.x', getPropertyFromGroup('playerStrums', 2, 'x') - 60);
			setProperty('splashUp.y', getPropertyFromGroup('playerStrums', 2, 'y') - 80);
			setProperty('splashUp.visible', true);
			setProperty('splashUp.antialiasing', false);
			objectPlayAnimation('splashUp', 'splash'.. getRandomInt(1, 3), true);
			setProperty('splashUp.animation.curAnim.frameRate', 16 + getRandomInt(0, 4));
		end
		if noteData == 3 and not isSustainNote then
			setProperty('splashRight.x', getPropertyFromGroup('playerStrums', 3, 'x') - 60);
			setProperty('splashRight.y', getPropertyFromGroup('playerStrums', 3, 'y') - 80);
			setProperty('splashRight.visible', true);
			setProperty('splashRight.antialiasing', false);
			objectPlayAnimation('splashRight', 'splash'.. getRandomInt(1, 3), true);
			setProperty('splashRight.animation.curAnim.frameRate', 16 + getRandomInt(0, 4));
		end 
	end
end

function onUpdate()
	if getProperty('splashLeft.animation.curAnim.finished') and getProperty('splashLeft.visible') then
		setProperty('splashLeft.visible', false);
	end
	if getProperty('splashDown.animation.curAnim.finished') and getProperty('splashDown.visible') then
		setProperty('splashDown.visible', false);
	end
	if getProperty('splashUp.animation.curAnim.finished') and getProperty('splashUp.visible') then
		setProperty('splashUp.visible', false);
	end
	if getProperty('splashRight.animation.curAnim.finished') and getProperty('splashRight.visible') then
		setProperty('splashRight.visible', false);
	end
end

function getRating(diff, noteType)
	if noteType == specialType then
		return '';  -- prevents rating so custom one can pop up, doesn't matter what it's called, just can't be sick, good, etc
	end

	diff = math.abs(diff);

	if diff <= getPropertyFromClass('ClientPrefs', 'badWindow') then
		if diff <= getPropertyFromClass('ClientPrefs', 'goodWindow') then
			if diff <= getPropertyFromClass('ClientPrefs', 'sickWindow') then
				return 'sick';
			end
			return 'good';
		end
		return 'bad';
	end
	return 'shit';
end