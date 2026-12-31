package scripting.events;

class ResizeEvent extends CancellableEvent
{
	public var width:Int;
	public var height:Int;

	public function new(width:Int, height:Int)
	{
		super();
		this.width = width;
		this.height = height;
	}
}
