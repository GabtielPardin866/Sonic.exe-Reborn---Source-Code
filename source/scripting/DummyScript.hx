package scripting;

// Stand-in for a script that doesn't exist (or isn't supported).
// Calls do nothing, `get`/`set` work on a plain map.
class DummyScript extends Script
{
	var vars:Map<String, Dynamic> = [];

	override public function get(variable:String):Dynamic
		return vars.get(variable);

	override public function set(variable:String, value:Dynamic):Void
		vars.set(variable, value);
}
