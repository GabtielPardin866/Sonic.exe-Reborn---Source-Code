package scripting.events;

import flixel.FlxState;

// Cancel it to replace the default transition with your own sprites (call `finish()` when done).
class TransitionCreationEvent extends CancellableEvent
{
	// true = covering the screen before switching, false = revealing the new state.
	public var transOut:Bool;
	// The state that is about to be loaded (only when `transOut`).
	public var newState:FlxState;

	public function new(transOut:Bool, ?newState:FlxState)
	{
		super();
		this.transOut = transOut;
		this.newState = newState;
	}
}
