// data/events/<event name>.hx loads when the chart uses that event.

function onEvent(event) {
	if (event.event.name != "Example Event") return;
	// event.event.params holds the values (value 1 and value 2 for psych charts)
	FlxG.camera.flash(FlxColor.WHITE, 0.5);
}
