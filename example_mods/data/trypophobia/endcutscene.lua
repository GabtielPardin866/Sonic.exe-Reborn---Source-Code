playVideo = true;
playDialogue = true;

function onEndSong()
	if isStoryMode and not seenCutscene then
		if playVideo then --Video cutscene plays first
			startVideo('checkoutfreeplay'); --Play video file from "videos/" folder
			playVideo = false;
			allowCountdown = true;
			return Function_Stop; --Prevents the song from starting naturally
		end
	end
	return Function_Continue; --Played video and dialogue, now the song can start normally
end