-- The Soulless cutscene (videos/soullessIntro.mp4) only plays when the song is picked in the sound test.
-- seenCutscene keeps it from playing again on Restart Song (it is reset when leaving the song).
local played = false
function onStartCountdown()
	if not played and not seenCutscene and getPropertyFromClass('PlayState', 'bootedFromSoundTest') then
		played = true
		setPropertyFromClass('PlayState', 'seenCutscene', true)
		startVideo('soullessIntro')
		return Function_Stop
	end
	return Function_Continue
end
