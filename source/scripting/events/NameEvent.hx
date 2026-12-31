package scripting.events;

class NameEvent extends CancellableEvent
{
	public var name:String;

	public function new(?name:String)
	{
		super();
		this.name = name;
	}
}
