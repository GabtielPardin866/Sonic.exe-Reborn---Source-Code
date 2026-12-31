package scripting;

import flixel.FlxG;
import flixel.FlxState;
import haxe.io.Path;

using StringTools;

// Scripts that run all the time, on every state:
// `data/global.hx` and everything inside `data/globals/`.
//
// Callbacks: `new`, `update(elapsed)`, `preUpdate(elapsed)`, `postUpdate(elapsed)`,
// `preStateSwitch`, `postStateSwitch`, `preStateCreate(state)`, `beatHit(curBeat)`, `stepHit(curStep)`,
// `focusGained`, `focusLost`, `gameResized(width, height)`, `preDraw`, `postDraw`, `destroy`.
//
// Redirect a state from here by replacing the requested one:
// ```haxe
// function preStateSwitch() {
//     if (FlxG.game._requestedState is MainMenuState)
//         FlxG.game._requestedState = new ModState("MyMenu");
// }
// ```
class GlobalScript
{
	public static var scripts:ScriptPack;
	static var initialized:Bool = false;
	static var lastStep:Int = -1;

	public static function init()
	{
		if (initialized) return;
		initialized = true;

		FlxG.signals.focusGained.add(function() call('focusGained'));
		FlxG.signals.focusLost.add(function() call('focusLost'));
		FlxG.signals.gameResized.add(function(w:Int, h:Int) call('gameResized', [w, h]));
		FlxG.signals.preDraw.add(function() call('preDraw'));
		FlxG.signals.postDraw.add(function() call('postDraw'));
		FlxG.signals.postStateSwitch.add(function() call('postStateSwitch'));
		FlxG.signals.preStateCreate.add(function(state:FlxState) call('preStateCreate', [state]));
		FlxG.signals.preStateSwitch.add(onPreStateSwitch);
		FlxG.signals.preUpdate.add(onPreUpdate);
		FlxG.signals.postUpdate.add(function() call('postUpdate', [FlxG.elapsed]));

		reload();
	}

	// Re-reads `data/config/flags.ini` and every global script.
	public static function reload()
	{
		if (scripts != null)
		{
			scripts.call('destroy');
			scripts.destroy();
		}
		Script.staticVariables.clear();
		ModFlags.reload();

		scripts = new ScriptPack('GlobalScript');
		var files:Array<String> = [];
		var main:String = ScriptPaths.script('data/global');
		if (main != null) files.push(main);
		for (f in ScriptPaths.folderScripts('data/globals', true))
			if (!Path.withoutDirectory(f).startsWith('LIB_')) files.push(f);

		for (f in files)
		{
			var s:Script = Script.create(f);
			scripts.add(s);
			s.load();
		}
	}

	static function onPreStateSwitch()
	{
		call('preStateSwitch');

		@:privateAccess var requested:FlxState = FlxG.game._requestedState;
		if (requested == null) return;
		var name:String = Type.getClassName(Type.getClass(requested));
		name = name.substr(name.lastIndexOf('.') + 1);
		if (requested is ModState || !ModFlags.MOD_REDIRECT_STATES.exists(name)) return;

		var target:String = ModFlags.MOD_REDIRECT_STATES.get(name);
		var cls:Class<Dynamic> = Type.resolveClass(target);
		@:privateAccess FlxG.game._requestedState = cls != null ? Type.createInstance(cls, []) : new ModState(target);
	}

	static function onPreUpdate()
	{
		call('preUpdate', [FlxG.elapsed]);
		call('update', [FlxG.elapsed]);

		var pos:Float = (Conductor.songPosition - ClientPrefs.noteOffset) / Conductor.stepCrochet;
		var step:Int = (Math.isNaN(pos) || !Math.isFinite(pos) || Math.abs(pos) > 1000000) ? lastStep : Math.floor(pos);
		if (step != lastStep)
		{
			// only small forward moves fire hits, a jump (seek, new song, editor) just resyncs
			if (step > lastStep && step - lastStep <= 16)
				for (s in (lastStep + 1)...(step + 1))
				{
					call('stepHit', [s]);
					if (s % 4 == 0) call('beatHit', [Std.int(s / 4)]);
				}
			lastStep = step;
		}

		if (ModFlags.ALLOW_DEV_RELOAD && FlxG.keys.justPressed.F5)
		{
			if (FlxG.keys.pressed.SHIFT)
			{
				Sys.println('[HScript] Reloading global scripts...');
				reload();
			}
			else if (!(FlxG.state is PlayState) && !(FlxG.state is editors.ChartingState))
			{
				Sys.println('[HScript] Reloading the current state...');
				FlxG.resetState();
			}
		}
	}

	public static function call(func:String, ?args:Array<Dynamic>):Dynamic
		return scripts != null ? scripts.call(func, args) : null;

	public static function event<T:scripting.events.CancellableEvent>(func:String, event:T):T
		return scripts != null ? scripts.event(func, event) : event;
}
