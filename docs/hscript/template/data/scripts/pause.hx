// Pause menu script (DEFAULT_PAUSE_SCRIPT, or PauseSubState.script = "data/scripts/pause" from a song script).

function create(event) {
	// event.options is the list of options, event.music the pause music
	event.options.remove("Change Difficulty");
	event.options.push("Exit to title");
	// event.cancel(); builds nothing, so the script can make its own pause menu
}

function onChangeItem(event) {}

function onSelectOption(event) {
	if (event.name == "Exit to title") {
		event.cancel();
		FlxG.sound.music.stop();
		FlxG.switchState(new TitleState());
	}
}
