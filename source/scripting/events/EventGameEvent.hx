package scripting.events;

// A chart event fired. `event.event.name`, `event.event.params` (array), `event.event.time`.
// Cancel it to skip the hardcoded handling.
class EventGameEvent extends CancellableEvent
{
	public var event:Dynamic;

	public function new(name:String, params:Array<Dynamic>, time:Float)
	{
		super();
		event = {name: name, params: params, time: time};
	}
}
