// data/stages/<name>.hx (or stages/<name>.hx) runs with the stage.
// Sprites from the xml are reachable by name, or with stage.getSprite("name").

function postCreate() {
	fog.blend = BlendMode.ADD;
}

function beatHit(curBeat:Int) {
	if (curBeat % 4 == 0) {
		fog.alpha = 0.8;
		FlxTween.tween(fog, {alpha: 0.5}, 0.4, {ease: FlxEase.quadOut});
	}
}
