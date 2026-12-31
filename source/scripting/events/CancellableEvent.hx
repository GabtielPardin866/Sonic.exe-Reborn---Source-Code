package scripting.events;

// Base for every event sent to scripts.
// Call `cancel()` inside a callback to skip the default behaviour.
//
// ```haxe
// function onPlayerHit(event) {
//     if (event.noteType == "Hurt Note") event.cancel();
// }
// ```
class CancellableEvent
{
	public var cancelled:Bool = false;

	// Free space to pass anything between scripts.
	public var data(get, set):Dynamic;
	var _data:Dynamic = null;

	@:noCompletion public var __continueCalls:Bool = true;

	public function new() {}

	// Cancels the default behaviour.
	// @param continueCalls If false, scripts after this one won't receive the event.
	public function cancel(continueCalls:Bool = true)
	{
		cancelled = true;
		__continueCalls = continueCalls;
	}

	// Same as `cancel(false)` by default: also stops the remaining scripts from receiving it.
	public function preventDefault(continueCalls:Bool = false)
		cancel(continueCalls);

	function get_data():Dynamic
	{
		if (_data == null) _data = {};
		return _data;
	}

	function set_data(v:Dynamic):Dynamic
		return _data = v;

	public function toString():String
	{
		var name:String = Type.getClassName(Type.getClass(this));
		name = name.substr(name.lastIndexOf('.') + 1);
		return '[$name' + (cancelled ? ' (Cancelled)]' : ']');
	}
}
