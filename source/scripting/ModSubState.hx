package scripting;

// A substate made entirely from a script: `data/states/<name>.hx`.
//
// ```haxe
// openSubState(new ModSubState("MyPopup"));
// ```
class ModSubState extends MusicBeatSubstate
{
	public static var lastName:String = null;
	public static var lastData:Dynamic = null;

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
