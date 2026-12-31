package;

import Conductor.BPMChangeEvent;
import flixel.FlxG;
import flixel.FlxSubState;
import flixel.FlxBasic;
import flixel.FlxSprite;
import scripting.Script;
import scripting.ScriptPack;
import scripting.ScriptPaths;
import scripting.events.CancellableEvent;
import scripting.events.DrawEvent;
import scripting.events.StateEvent;

class MusicBeatSubstate extends FlxSubState
{
	// Scripts attached to this substate: `data/states/<SubstateName>.hx` (and the folder with that name).
	// Same callbacks as the states, plus `onClose`.
	public var stateScripts:ScriptPack;
	public var scriptsAllowed:Bool = true;
	public var scriptName:String = null;
	var __scriptsLoaded:Bool = false;
	var __postCreated:Bool = false;

	public function new(scriptsAllowed:Bool = true, ?scriptName:String)
	{
		super();
		this.scriptsAllowed = scriptsAllowed;
		this.scriptName = scriptName;
	}

	function loadScript()
	{
		__scriptsLoaded = true;
		if (stateScripts == null)
		{
			stateScripts = new ScriptPack(MusicBeatState.shortClassName(this));
			stateScripts.setParent(this);
		}
		if (!scriptsAllowed || stateScripts.scripts.length > 0) return;

		var key:String = 'data/states/' + (scriptName != null ? scriptName : MusicBeatState.shortClassName(this));
		var files:Array<String> = [];
		var main:String = ScriptPaths.script(key);
		if (main != null) files.push(main);
		for (f in ScriptPaths.folderScripts(key, true)) files.push(f);
		for (f in files)
		{
			var script:Script = Script.create(f);
			stateScripts.add(script);
			script.load();
		}
	}

	public function call(name:String, ?args:Array<Dynamic>, ?defaultVal:Dynamic):Dynamic
	{
		if (stateScripts == null) return defaultVal;
		var r:Dynamic = stateScripts.call(name, args);
		return r != null ? r : defaultVal;
	}

	public function event<T:CancellableEvent>(name:String, event:T):T
	{
		if (stateScripts != null) stateScripts.event(name, event);
		return event;
	}

	inline function hasScripts():Bool
		return stateScripts != null && stateScripts.scripts.length > 0;

	override function create()
	{
		if (!__scriptsLoaded) loadScript();
		super.create();
		call('create');
	}

	private var lastBeat:Float = 0;
	private var lastStep:Float = 0;

	private var curStep:Int = 0;
	private var curBeat:Int = 0;

	private var curDecStep:Float = 0;
	private var curDecBeat:Float = 0;
	private var controls(get, never):Controls;

	inline function get_controls():Controls
		return PlayerSettings.player1.controls;

	override function tryUpdate(elapsed:Float):Void
	{
		// substates built in new() never get create() called by flixel before their first frame
		if (!__scriptsLoaded)
		{
			loadScript();
			call('create');
		}
		if (!__postCreated)
		{
			__postCreated = true;
			call('postCreate');
		}
		call('preUpdate', [elapsed]);
		call('update', [elapsed]);
		super.tryUpdate(elapsed);
		call('postUpdate', [elapsed]);
	}

	override function update(elapsed:Float)
	{
		//everyStep();
		var oldStep:Int = curStep;

		updateCurStep();
		updateBeat();

		if (oldStep != curStep && curStep > 0)
		{
			stepHit();
			if (hasScripts())
			{
				call('stepHit', [curStep]);
				if (curStep % 4 == 0) call('beatHit', [curBeat]);
			}
		}

		super.update(elapsed);
	}

	override public function draw()
	{
		if (!hasScripts())
		{
			super.draw();
			return;
		}
		var e:DrawEvent = event('draw', new DrawEvent());
		if (!e.cancelled) super.draw();
		event('postDraw', e);
	}

	override public function openSubState(subState:FlxSubState)
	{
		if (hasScripts())
		{
			var e:StateEvent = event('onOpenSubState', new StateEvent(subState));
			if (e.cancelled) return;
			if (e.substate is FlxSubState) subState = cast e.substate;
		}
		super.openSubState(subState);
	}

	override public function closeSubState()
	{
		if (hasScripts())
		{
			var e:StateEvent = event('onCloseSubState', new StateEvent(subState));
			if (e.cancelled) return;
		}
		super.closeSubState();
	}

	override public function close()
	{
		if (hasScripts())
		{
			var e:CancellableEvent = event('onClose', new CancellableEvent());
			if (e.cancelled) return;
		}
		super.close();
	}

	override public function destroy()
	{
		call('destroy');
		if (stateScripts != null)
		{
			stateScripts.destroy();
			stateScripts = null;
		}
		super.destroy();
	}

	private function updateBeat():Void
	{
		curBeat = Math.floor(curStep / 4);
		curDecBeat = curDecStep/4;
	}

	private function updateCurStep():Void
	{
		var lastChange = Conductor.getBPMFromSeconds(Conductor.songPosition);

		var shit = ((Conductor.songPosition - ClientPrefs.noteOffset) - lastChange.songTime) / lastChange.stepCrochet;
		curDecStep = lastChange.stepTime + shit;
		curStep = lastChange.stepTime + Math.floor(shit);
	}

	public function stepHit():Void
	{
		if (curStep % 4 == 0)
			beatHit();
	}

	public function beatHit():Void
	{
		//do literally nothing dumbass
	}
}
