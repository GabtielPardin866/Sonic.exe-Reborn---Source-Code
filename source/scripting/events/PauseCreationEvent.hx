package scripting.events;

// Pause menu is about to be built. Cancel it to build your own pause from the script.
class PauseCreationEvent extends CancellableEvent
{
	public var music:String;
	public var options:Array<String>;

	public function new(music:String, options:Array<String>)
	{
		super();
		this.music = music;
		this.options = options;
	}
}
