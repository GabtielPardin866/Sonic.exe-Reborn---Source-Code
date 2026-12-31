function onCreate()
	-- Make gf invisible at the start
	setProperty('gf.alpha', 0)
end

function onStepHit()
end

local healthDrainActive = false

function onStepHit()
	-- Fade in at step 1555
	if curStep == 1555 then
		doTweenAlpha('gfFadeIn', 'gf', 1, 1, 'linear')
		healthDrainActive = true
	end

	-- Fade out at step 1838
	if curStep == 1838 then
		doTweenAlpha('gfFadeOut', 'gf', 0, 1, 'linear')
		healthDrainActive = false
	end
end

function onUpdate(elapsed)
	if healthDrainActive then
		-- Prevent health regen and drain health at a moderate rate
		if getProperty('health') > 0.05 then
			setProperty('health', getProperty('health') - 0.003) -- Moderate drain rate
		end
	end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
	if healthDrainActive then
		-- Prevent health gain from hitting notes
		setProperty('health', getProperty('health'))
	end
end

function noteMiss(id, direction, noteType, isSustainNote)
	if healthDrainActive then
		-- Increase damage from missing notes
		setProperty('health', getProperty('health') - 0.1) -- Increase this value for more damage
	end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	if healthDrainActive then
		-- Opponent drains player's health (moderate)
		if getProperty('health') > 0.05 then
			setProperty('health', getProperty('health') - 0.018) -- Moderate opponent drain
		end
	end
end
