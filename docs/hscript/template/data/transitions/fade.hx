// Set it in flags.ini (DEFAULT_TRANSITION_SCRIPT=data/transitions/fade)
// or from any script: MusicBeatTransition.script = "data/transitions/fade";

var black:FlxSprite;

function create(event) {
	// event.transOut is true while covering the screen (before the switch), false while revealing it
	event.cancel(); // skip the default transition and draw our own

	black = new FlxSprite().makeGraphic(1, 1, FlxColor.BLACK);
	black.setGraphicSize(FlxG.width, FlxG.height);
	black.updateHitbox();
	black.alpha = event.transOut ? 0 : 1;
	add(black);

	FlxTween.tween(black, {alpha: event.transOut ? 1 : 0}, 0.4, {onComplete: function(_) finish()});
}

function onFinish(event) {
	// event.cancel() here keeps the transition on screen
}
