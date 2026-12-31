package scripting.events;

import flixel.FlxSprite;
import flixel.system.FlxSound;
import flixel.tweens.FlxTween;

// One countdown tick (0 = three, 1 = two, 2 = one, 3 = go, 4 = song start).
// Change `spritePath` / `soundPath` or cancel to skip the default sprite and sound.
class CountdownEvent extends CancellableEvent
{
	public var swagCounter:Int;
	public var volume:Float = 0.6;
	public var soundPath:String;
	public var spritePath:String;
	public var scale:Float = 1;
	public var antialiasing:Bool = true;

	// Only filled in `onPostCountdown`.
	public var sprite:FlxSprite;
	public var spriteTween:FlxTween;
	public var sound:FlxSound;

	public function new(swagCounter:Int, spritePath:String, soundPath:String)
	{
		super();
		this.swagCounter = swagCounter;
		this.spritePath = spritePath;
		this.soundPath = soundPath;
	}
}
