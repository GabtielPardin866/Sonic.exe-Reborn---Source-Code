package;

import Conductor.BPMChangeEvent;
import flixel.FlxG;
import flixel.addons.ui.FlxUIState;
import flixel.math.FlxRect;
import flixel.util.FlxTimer;
import flixel.addons.transition.FlxTransitionableState;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.FlxSprite;
import flixel.util.FlxColor;
import flixel.util.FlxGradient;
import flixel.FlxState;
import flixel.FlxCamera;
import flixel.FlxBasic;
import flixel.FlxSubState;
import scripting.Script;
import scripting.ScriptPack;
import scripting.ScriptPaths;
import scripting.MusicBeatTransition;
import scripting.ModFlags;
import scripting.events.CancellableEvent;
import scripting.events.DrawEvent;
import scripting.events.ResizeEvent;
import scripting.events.StateEvent;

class MusicBeatState extends FlxUIState
{
	// Scripts attached to this state: `data/states/<StateName>.hx` and every script inside `data/states/<StateName>/`.
	// Callbacks: create, postCreate, preUpdate, update, postUpdate, stepHit, beatHit, measureHit,
	// onOpenSubState, onCloseSubState, onStateSwitch, onFocus, onFocusLost, onResize, draw, postDraw, destroy.
	public var stateScripts:ScriptPack;
	public var scriptsAllowed:Bool = true;
	// Script name to use instead of the class name (ModState uses this).
	public var scriptName:String = null;
	var __postCreated:Bool = false;

	public function new(scriptsAllowed:Bool = true, ?scriptName:String)
	{
		super();
		this.scriptsAllowed = scriptsAllowed;
		this.scriptName = scriptName;
	}

	public static function shortClassName(obj:Dynamic):String
	{
		var name:String = Type.getClassName(Type.getClass(obj));
		return name.substr(name.lastIndexOf('.') + 1);
	}

	function loadScript()
	{
		if (stateScripts == null)
		{
			stateScripts = new ScriptPack(shortClassName(this));
			stateScripts.setParent(this);
		}
		if (!scriptsAllowed || stateScripts.scripts.length > 0) return;

		var key:String = 'data/states/' + (scriptName != null ? scriptName : shortClassName(this));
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

	// Calls a function on the state scripts.
	public function call(name:String, ?args:Array<Dynamic>, ?defaultVal:Dynamic):Dynamic
	{
		if (stateScripts == null) return defaultVal;
		var r:Dynamic = stateScripts.call(name, args);
		return r != null ? r : defaultVal;
	}

	// Sends an event to the state scripts.
	public function event<T:CancellableEvent>(name:String, event:T):T
	{
		if (stateScripts != null) stateScripts.event(name, event);
		return event;
	}

	inline function hasScripts():Bool
		return stateScripts != null && stateScripts.scripts.length > 0;

	override function tryUpdate(elapsed:Float):Void
	{
		if (!__postCreated)
		{
			__postCreated = true;
			call('postCreate');
		}
		if (persistentUpdate || subState == null)
		{
			call('preUpdate', [elapsed]);
			call('update', [elapsed]);
		}
		super.tryUpdate(elapsed);
		if (persistentUpdate || subState == null) call('postUpdate', [elapsed]);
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
		if (hasScripts() && !(subState is CustomFadeTransition))
		{
			var e:StateEvent = event('onOpenSubState', new StateEvent(subState));
			if (e.cancelled) return;
			if (e.substate is FlxSubState) subState = cast e.substate;
		}
		super.openSubState(subState);
	}

	override public function closeSubState()
	{
		if (hasScripts() && !(subState is CustomFadeTransition))
		{
			var e:StateEvent = event('onCloseSubState', new StateEvent(subState));
			if (e.cancelled) return;
		}
		super.closeSubState();
	}

	override public function onFocus()
	{
		super.onFocus();
		call('onFocus');
	}

	override public function onFocusLost()
	{
		super.onFocusLost();
		call('onFocusLost');
	}

	override public function onResize(w:Int, h:Int)
	{
		super.onResize(w, h);
		event('onResize', new ResizeEvent(w, h));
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
	private var curSection:Int = 0;
	private var stepsToDo:Int = 0;

	private var curStep:Int = 0;
	private var curBeat:Int = 0;

	private var curDecStep:Float = 0;
	private var curDecBeat:Float = 0;
	private var controls(get, never):Controls;

	public static var camBeat:FlxCamera;

	inline function get_controls():Controls
		return PlayerSettings.player1.controls;

	override function create() {
		loadScript();
		camBeat = FlxG.camera;
		var skip:Bool = FlxTransitionableState.skipNextTransOut || ModFlags.DISABLE_TRANSITIONS;
		super.create();

		if(!skip) {
			openSubState(new CustomFadeTransition(0.7, true));
		}
		FlxTransitionableState.skipNextTransOut = false;
		call('create');
	}

	override function update(elapsed:Float)
	{
		//everyStep();
		var oldStep:Int = curStep;

		updateCurStep();
		updateBeat();

		if (oldStep != curStep)
		{
			if(curStep > 0)
			{
				stepHit();
				if (hasScripts())
				{
					call('stepHit', [curStep]);
					if (curStep % 4 == 0) call('beatHit', [curBeat]);
				}
			}

			if(PlayState.SONG != null)
			{
				if (oldStep < curStep)
					updateSection();
				else
					rollbackSection();
			}
		}

		if(FlxG.save.data != null) FlxG.save.data.fullscreen = FlxG.fullscreen;

		super.update(elapsed);
	}

	private function updateSection():Void
	{
		if(stepsToDo < 1) stepsToDo = Math.round(getBeatsOnSection() * 4);
		while(curStep >= stepsToDo)
		{
			curSection++;
			var beats:Float = getBeatsOnSection();
			stepsToDo += Math.round(beats * 4);
			sectionHit();
			call('measureHit', [curSection]);
		}
	}

	private function rollbackSection():Void
	{
		if(curStep < 0) return;

		var lastSection:Int = curSection;
		curSection = 0;
		stepsToDo = 0;
		for (i in 0...PlayState.SONG.notes.length)
		{
			if (PlayState.SONG.notes[i] != null)
			{
				stepsToDo += Math.round(getBeatsOnSection() * 4);
				if(stepsToDo > curStep) break;
				
				curSection++;
			}
		}

		if(curSection > lastSection) sectionHit();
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

	public static function switchState(nextState:FlxState) {
		// Custom made Trans in
		var curState:Dynamic = FlxG.state;
		var leState:MusicBeatState = curState;
		if (leState != null && leState.hasScripts())
		{
			var e:StateEvent = leState.event('onStateSwitch', new StateEvent(nextState));
			if (e.cancelled) return;
			if (e.substate != null) nextState = e.substate;
		}
		if (ModFlags.DISABLE_TRANSITIONS) FlxTransitionableState.skipNextTransIn = true;
		if(!FlxTransitionableState.skipNextTransIn) {
			CustomFadeTransition.nextState = nextState == FlxG.state ? null : nextState;
			leState.openSubState(new CustomFadeTransition(0.6, false));
			if(nextState == FlxG.state) {
				CustomFadeTransition.finishCallback = function() {
					FlxG.resetState();
				};
				//trace('resetted');
			} else {
				CustomFadeTransition.finishCallback = function() {
					FlxG.switchState(nextState);
				};
				//trace('changed state');
			}
			return;
		}
		FlxTransitionableState.skipNextTransIn = false;
		FlxG.switchState(nextState);
	}

	public static function resetState() {
		MusicBeatState.switchState(FlxG.state);
	}

	public static function getState():MusicBeatState {
		var curState:Dynamic = FlxG.state;
		var leState:MusicBeatState = curState;
		return leState;
	}

	public function stepHit():Void
	{
		if (curStep % 4 == 0)
			beatHit();
	}

	public function beatHit():Void
	{
		//trace('Beat: ' + curBeat);
	}

	public function sectionHit():Void
	{
		//trace('Section: ' + curSection + ', Beat: ' + curBeat + ', Step: ' + curStep);
	}

	function getBeatsOnSection()
	{
		var val:Null<Float> = 4;
		if(PlayState.SONG != null && PlayState.SONG.notes[curSection] != null) val = PlayState.SONG.notes[curSection].sectionBeats;
		return val == null ? 4 : val;
	}
}
