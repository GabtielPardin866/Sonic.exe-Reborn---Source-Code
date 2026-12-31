// Game over script (DEFAULT_GAMEOVER_SCRIPT, or GameOverSubstate.script = "data/scripts/gameover").

function create(event) {
	// event.cancel(); skips the default death animation, sounds and controls
}

function postCreate() {}

function onRetry(event) {
	// event.cancel(); stops the retry
}

function onExit(event) {}
