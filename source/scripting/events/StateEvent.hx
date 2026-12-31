package scripting.events;

import flixel.FlxState;

// Sent when a substate opens/closes or the state switches.
class StateEvent extends CancellableEvent
{
	// The substate (or next state, for `onStateSwitch`). Can be replaced.
	public var substate:FlxState;

	public function new(?substate:FlxState)
	{
		super();
		this.substate = substate;
	}
}
