package scripting;

// A state made entirely from a script: `data/states/<name>.hx`.
//
// ```haxe
// FlxG.switchState(new ModState("MyMenu"));          // or MusicBeatState.switchState(...) for the transition
// FlxG.switchState(new ModState("MyMenu", {from: "title"}));  // `data` is readable from the script
// ```
class ModState extends MusicBeatState
{
	public static var lastName:String = null;
	public static var lastData:Dynamic = null;

	// Extra data passed when the state was created.
	public var data:Dynamic = null;

	public function new(?stateName:String, ?data:Dynamic)
	{
		if (stateName != null && stateName != lastName)
		{
			lastName = stateName;
			lastData = null;
		}
		if (data != null) lastData = data;
		this.data = lastData;
		super(true, lastName);
	}
}
