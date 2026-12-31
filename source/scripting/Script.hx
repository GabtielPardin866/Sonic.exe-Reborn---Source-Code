package scripting;

import flixel.FlxBasic;
import haxe.io.Path;

// A script attached to the game.
// Use `Script.create(path)` to make one, then `load()` it.
class Script extends FlxBasic
{
	// Shared between every script: `static var thing = 0;` inside a script lives here.
	// Cleared when the global scripts are reloaded.
	public static var staticVariables:Map<String, Dynamic> = [];

	// The script being executed right now.
	public static var curScript:Script = null;

	// File name with the extension (`MainMenuState.hx`).
	public var fileName:String;
	// File name without the extension.
	public var name:String;
	// Path the script was loaded from.
	public var path:String;
	// Pack this script belongs to, if any.
	public var parentPack:ScriptPack = null;

	// Creates the right kind of script for the file (a `DummyScript` if it doesn't exist).
	public static function create(path:String):Script
	{
		if (path != null && ScriptPaths.isScript(path))
		{
			var real:String = ScriptPaths.script(path);
			if (real != null) return new HScript(real);
		}
		return new DummyScript(path);
	}

	// Loads the script inside `folder` (without extension). Returns a `DummyScript` if there's none.
	public static function fromKey(key:String):Script
	{
		var real:String = ScriptPaths.script(key);
		return real != null ? new HScript(real) : new DummyScript(key);
	}

	public function new(path:String)
	{
		super();
		this.path = path;
		fileName = path != null ? Path.withoutDirectory(path) : 'dummy';
		name = Path.withoutExtension(fileName);
		onCreate(path);
	}

	// Runs the script body (variables and functions get defined), then calls `new()`.
	public function load()
	{
		var last:Script = curScript;
		curScript = this;
		onLoad();
		curScript = last;
	}

	// Calls a function of the script. Returns null if it doesn't exist.
	public function call(func:String, ?args:Array<Dynamic>):Dynamic
	{
		if (!active) return null;
		var last:Script = curScript;
		curScript = this;
		var result:Dynamic = onCall(func, args == null ? [] : args);
		curScript = last;
		return result;
	}

	// Makes the fields of `parent` usable directly from the script (`add(sprite)` instead of `state.add(sprite)`).
	public function setParent(parent:Dynamic) {}

	// Map shared by every script of a pack: `public var thing` lives here.
	public function setPublicMap(map:Map<String, Dynamic>) {}

	public function get(variable:String):Dynamic
		return null;

	public function set(variable:String, value:Dynamic):Void {}

	public function functionExists(func:String):Bool
		return false;

	// Reloads the file from disk, keeping the variables.
	public function reload() {}

	// Stops receiving calls (from the script itself: `disableScript()`).
	public function disable()
		active = false;

	public function trace(v:Dynamic)
		haxe.Log.trace(v, {fileName: fileName, lineNumber: 0, className: '', methodName: ''});

	// to override
	function onCreate(path:String) {}
	function onLoad() {}
	function onCall(func:String, args:Array<Dynamic>):Dynamic return null;

	override function destroy()
	{
		if (parentPack != null) parentPack.scripts.remove(this);
		parentPack = null;
		super.destroy();
	}

	override public function toString():String
		return '[Script $fileName]';
}
