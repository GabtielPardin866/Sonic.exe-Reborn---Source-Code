package scripting.events;

// A menu selection changed. Edit `value` to pick another item.
class MenuChangeEvent extends CancellableEvent
{
	public var oldValue:Int;
	public var value:Int;
	public var change:Int;
	public var playMenuSFX:Bool = true;

	public function new(oldValue:Int, value:Int, change:Int)
	{
		super();
		this.oldValue = oldValue;
		this.value = value;
		this.change = change;
	}
}
