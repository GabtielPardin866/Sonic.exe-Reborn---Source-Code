package scripting;

import hscript.Expr;
import hscript.Expr.Error;
import hscript.Interp;
import hscript.Parser;

using StringTools;

// A `.hx` script (also `.hscript`, `.hsc`, `.hxs`).
class HScript extends Script
{
	public var interp:Interp;
	public var parser:Parser;
	public var expr:Expr;
	public var code:String = null;

	var importedPaths:Map<String, Bool> = [];
	static var redirectsReady:Bool = false;

	public static function makeParser():Parser
	{
		var p:Parser = new Parser();
		p.allowJSON = p.allowMetadata = p.allowTypes = true;
		p.preprocessorValues = ScriptDefaults.defines();
		return p;
	}

	override function onCreate(path:String)
	{
		if (!redirectsReady)
		{
			redirectsReady = true;
			for (from => to in ScriptDefaults.importRedirects())
				Interp.importRedirects.set(from, to);
		}

		interp = new Interp();
		parser = makeParser();

		interp.errorHandler = onError;
		interp.importFailedCallback = importFailed;
		interp.staticVariables = Script.staticVariables;
		interp.allowStaticVariables = interp.allowPublicVariables = true;

		for (k => v in ScriptDefaults.variables())
			interp.variables.set(k, v);

		interp.variables.set('trace', Reflect.makeVarArgs(function(args:Array<Dynamic>) {
			var msg:String = Std.string(args.shift());
			for (a in args) msg += ', ' + Std.string(a);
			var pos = interp.posInfos();
			ScriptLog.print('$fileName:${pos.lineNumber}: $msg');
		}));
		interp.variables.set('__script__', this);
		interp.variables.set('disableScript', function() disable());
		interp.variables.set('importScript', importScript);

		code = ScriptPaths.getText(path);
		loadFromString(code);
	}

	function loadFromString(text:String)
	{
		expr = null;
		if (text == null || text.trim().length == 0) return;
		try
		{
			parser.line = 1;
			expr = parser.parseString(StringInterpolation.process(text), fileName);
		}
		catch (e:Error)
		{
			onError(e);
		}
		catch (e:Dynamic)
		{
			ScriptLog.error('$fileName: ' + Std.string(e));
		}
	}

	override function onLoad()
	{
		if (expr == null) return;
		try
		{
			interp.execute(expr);
		}
		catch (e:Error)
		{
			onError(e);
			return;
		}
		catch (e:Dynamic)
		{
			ScriptLog.error('$fileName: ' + Std.string(e));
			return;
		}
		call('new');
	}

	override function onCall(func:String, args:Array<Dynamic>):Dynamic
	{
		if (interp == null || !interp.variables.exists(func)) return null;
		var f:Dynamic = interp.variables.get(func);
		if (!Reflect.isFunction(f)) return null;
		try
		{
			return Reflect.callMethod(null, f, args);
		}
		catch (e:Error)
		{
			onError(e);
		}
		catch (e:Dynamic)
		{
			var pos = interp.posInfos();
			ScriptLog.error('$fileName:${pos.lineNumber}: ' + Std.string(e) + ' (in $func)');
		}
		return null;
	}

	override public function functionExists(func:String):Bool
		return interp != null && interp.variables.exists(func);

	override public function get(variable:String):Dynamic
		return interp != null ? interp.variables.get(variable) : null;

	override public function set(variable:String, value:Dynamic):Void
		if (interp != null) interp.variables.set(variable, value);

	override public function setParent(parent:Dynamic)
		interp.scriptObject = parent;

	override public function setPublicMap(map:Map<String, Dynamic>)
		interp.publicVariables = map;

	override public function reload()
	{
		var saved:Map<String, Dynamic> = [];
		var defaults:Map<String, Dynamic> = ScriptDefaults.variables();
		for (k => v in interp.variables)
			if (!Reflect.isFunction(v) && !defaults.exists(k)) saved.set(k, v);

		var parent:Dynamic = interp.scriptObject;
		var publics:Map<String, Dynamic> = interp.publicVariables;
		onCreate(path);
		interp.scriptObject = parent;
		if (publics != null) interp.publicVariables = publics;
		load();
		for (k => v in saved) interp.variables.set(k, v);
	}

	// `importScript("data/scripts/utils")` loads another script into the same pack
	// and returns it, so its functions can be called: `importScript("x").call("func")`.
	public function importScript(key:String):Script
	{
		var real:String = ScriptPaths.script(key);
		if (real == null)
		{
			ScriptLog.error('$fileName: importScript: "$key" not found');
			return new DummyScript(key);
		}
		if (parentPack != null)
			for (s in parentPack.scripts)
				if (s.path == real) return s;

		var s:Script = Script.create(real);
		if (parentPack != null) parentPack.add(s);
		else if (interp.scriptObject != null) s.setParent(interp.scriptObject);
		s.load();
		return s;
	}

	// `import` of something that isn't a class: looks for a script with that path
	// (`import data.scripts.Utils;` runs `data/scripts/Utils.hx` inside this script).
	function importFailed(cl:Array<String>):Bool
	{
		var key:String = cl.join('/');
		for (prefix in ['source/', ''])
		{
			var real:String = ScriptPaths.script(prefix + key);
			if (real == null) continue;
			if (importedPaths.exists(real)) return true;
			importedPaths.set(real, true);
			var text:String = ScriptPaths.getText(real);
			if (text == null) return false;
			try
			{
				var p:Parser = makeParser();
				var e:Expr = p.parseString(StringInterpolation.process(text), key + '.hx');
				interp.execute(e);
			}
			catch (e:Error)
			{
				onError(e);
			}
			catch (e:Dynamic)
			{
				ScriptLog.error('$key.hx: ' + Std.string(e));
			}
			return true;
		}
		return false;
	}

	function onError(e:Error)
	{
		var msg:String = e.toString();
		var head:String = '${e.origin}:${e.line}: ';
		while (msg.startsWith(head)) msg = msg.substr(head.length);
		ScriptLog.error(head + msg);
	}

	override function destroy()
	{
		super.destroy();
		interp = null;
		parser = null;
		expr = null;
	}
}
