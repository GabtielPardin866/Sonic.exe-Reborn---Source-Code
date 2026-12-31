package scripting;

// Picks the script used by every screen transition.
//
// ```haxe
// MusicBeatTransition.script = "data/transitions/slide"; // from global.hx, or DEFAULT_TRANSITION_SCRIPT in flags.ini
// ```
//
// The transition script gets `create(event)`, `postCreate(event)`, `update(elapsed)`, `postUpdate(elapsed)`,
// `onFinish(event)`, `onPostFinish()` and `destroy()`. Its parent is the transition itself, so `add()`,
// `transOut`, `newState`, `transitionCamera` and `finish()` work directly.
// Cancel `create` to draw your own transition, and call `finish()` when it's done.
class MusicBeatTransition
{
	// Script path without extension (empty = default transition).
	public static var script:String = '';
}
