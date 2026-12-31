// data/notes/<note type>.hx loads when the chart uses that note type.

function onNoteCreation(event) {
	if (event.noteType != "Example Note") return;
	event.note.color = FlxColor.PURPLE;
}

function onPlayerHit(event) {
	if (event.noteType != "Example Note") return;
	event.healthGain = 0.1;
	event.countAsCombo = false;
}

function onPlayerMiss(event) {
	if (event.noteType != "Example Note") return;
	event.cancel(); // missing this note does nothing
}
