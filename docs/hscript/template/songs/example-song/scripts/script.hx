// Every .hx inside songs/<song>/scripts/ runs with the song (data/<song>/*.hx too).
// `game` is the PlayState. Lua scripts of the same song keep working next to this.

function create() {
	// stage and characters exist, notes are not spawned yet
}

function postCreate() {
	game.iconP2.visible = false;
}

function onStartCountdown(event) {
	// event.cancel(); to hold the countdown (call game.startCountdown() later)
}

function onCountdown(event) {
	// event.swagCounter: 0 = "3", 1 = ready, 2 = set, 3 = go
	if (event.swagCounter == 3) event.soundPath = null; // no "go" sound
}

function onSongStart() {}

function onDadHit(event) {
	if (game.health > 0.2) game.health -= 0.01;
}

function onPlayerHit(event) {
	// event.note, event.direction, event.healthGain, event.anim
	// event.preventAnim(); event.preventStrumGlow(); event.preventDeletion();
}

function onPlayerMiss(event) {
	// event.ghostMiss is true for a key press with no note
}

function onCameraMove(event) {
	// event.target is "dad", "boyfriend" or "gf"
	if (event.target == "boyfriend") event.position.x -= 40;
}

function onEvent(event) {
	trace("event: " + event.event.name);
}

function beatHit(curBeat:Int) {
	if (curBeat % 8 == 0) game.camGame.zoom += 0.03;
}

function stepHit(curStep:Int) {}
function measureHit(curMeasure:Int) {}

function update(elapsed:Float) {}
function postUpdate(elapsed:Float) {}

function onGamePause(event) {}
function onGameOver(event) {
	// event.deathCharID, event.gameOverSong, event.lossSFX, event.retrySFX
}

function onSongEnd(event) {}
function destroy() {}
