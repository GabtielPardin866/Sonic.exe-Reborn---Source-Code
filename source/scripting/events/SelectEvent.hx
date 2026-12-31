package scripting.events;

// An option was picked in a menu (main menu, pause, freeplay...).
class SelectEvent extends CancellableEvent
{
	// Name of the option (or song).
	public var name:String;
	// Index of the option in its list.
	public var index:Int;
	// Difficulty, only filled in by the freeplay.
	public var difficulty:String;

	public function new(name:String, index:Int, ?difficulty:String)
	{
		super();
		this.name = name;
		this.index = index;
		this.difficulty = difficulty;
	}
}
