package scripting;

import scripting.events.CancellableEvent;

// A group of scripts sharing a parent object and public variables.
// Calls go to every script, in the order they were added.
class ScriptPack extends Script
{
	public var scripts:Array<Script> = [];
	public var parent:Dynamic = null;
	public var publicVariables:Map<String, Dynamic> = [];

	public function new(name:String)
	{
		super(null);
		fileName = this.name = name;
	}

	public function add(script:Script)
	{
		if (script == null || scripts.contains(script)) return;
		scripts.push(script);
		setup(script);
	}

	public function insert(pos:Int, script:Script)
	{
		if (script == null || scripts.contains(script)) return;
		scripts.insert(pos, script);
		setup(script);
	}

	function setup(script:Script)
	{
		script.parentPack = this;
		script.setPublicMap(publicVariables);
		if (parent != null) script.setParent(parent);
	}

	public function remove(script:Script)
	{
		scripts.remove(script);
		if (script.parentPack == this) script.parentPack = null;
	}

	public function contains(script:Script):Bool
		return scripts.contains(script);

	// First script with that file name (with or without extension) or path.
	public function getByName(name:String):Script
	{
		for (s in scripts)
			if (s.fileName == name || s.name == name) return s;
		return null;
	}

	public function getByPath(path:String):Script
	{
		for (s in scripts)
			if (s.path == path) return s;
		return null;
	}

	override public function load()
		for (s in scripts.copy()) s.load();

	override public function reload()
		for (s in scripts.copy()) s.reload();

	// Calls `func` on every script. Returns the last value that wasn't null.
	override public function call(func:String, ?args:Array<Dynamic>):Dynamic
	{
		if (!active) return null;
		var result:Dynamic = null;
		for (s in scripts.copy())
		{
			if (!s.active) continue;
			var r:Dynamic = s.call(func, args);
			if (r != null) result = r;
		}
		return result;
	}

	// Calls `func` on every script and gives back every return value.
	public function callAll(func:String, ?args:Array<Dynamic>):Array<Dynamic>
	{
		var results:Array<Dynamic> = [];
		if (!active) return results;
		for (s in scripts.copy())
			if (s.active) results.push(s.call(func, args));
		return results;
	}

	// Sends an event to every script, stopping early if one cancelled it with `cancel(false)`.
	public function event<T:CancellableEvent>(func:String, event:T):T
	{
		if (!active) return event;
		for (s in scripts.copy())
		{
			if (!s.active) continue;
			s.call(func, [event]);
			if (!event.__continueCalls) break;
		}
		return event;
	}

	override public function functionExists(func:String):Bool
	{
		for (s in scripts) if (s.functionExists(func)) return true;
		return false;
	}

	override public function get(variable:String):Dynamic
	{
		for (s in scripts)
		{
			var v:Dynamic = s.get(variable);
			if (v != null) return v;
		}
		return null;
	}

	override public function set(variable:String, value:Dynamic):Void
		for (s in scripts) s.set(variable, value);

	override public function setParent(parent:Dynamic)
	{
		this.parent = parent;
		for (s in scripts) s.setParent(parent);
	}

	override function destroy()
	{
		for (s in scripts.copy())
		{
			s.parentPack = null;
			s.destroy();
		}
		scripts = [];
		parent = null;
		super.destroy();
	}

	override public function toString():String
		return '[ScriptPack $name (${scripts.length})]';
}
