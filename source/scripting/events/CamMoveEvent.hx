package scripting.events;

import flixel.math.FlxPoint;

// The camera is about to focus someone. Edit `position` or cancel to keep it still.
class CamMoveEvent extends CancellableEvent
{
	public var position:FlxPoint;
	// "dad", "boyfriend" or "gf".
	public var target:String;

	public function new(position:FlxPoint, target:String)
	{
		super();
		this.position = position;
		this.target = target;
	}
}
