package scripting;

import flixel.FlxG;
import openfl.Lib;
import openfl.events.Event;
import openfl.text.TextField;
import openfl.text.TextFormat;

// Script traces and errors: printed to the console and shown on top of the game for a few seconds.
class ScriptLog
{
	// Show errors on screen (traces only go to the console).
	public static var showErrors:Bool = true;
	// Also show `trace()` calls on screen.
	public static var showTraces:Bool = false;
	public static var lifetime:Float = 6;
	static inline var MAX_LINES:Int = 12;

	static var field:TextField;
	static var lines:Array<{text:String, color:Int, time:Float}> = [];
	static var lastTime:Float = 0;

	public static function print(msg:String)
	{
		Sys.println('[HScript] $msg');
		if (showTraces) push(msg, 0xFFFFFF);
	}

	public static function error(msg:String)
	{
		Sys.println('[HScript ERROR] $msg');
		if (showErrors) push(msg, 0xFF5050);
	}

	public static function warn(msg:String)
	{
		Sys.println('[HScript WARNING] $msg');
		if (showErrors) push(msg, 0xFFD040);
	}

	static function push(msg:String, color:Int)
	{
		if (Lib.current == null || Lib.current.stage == null) return;
		if (field == null)
		{
			field = new TextField();
			field.selectable = false;
			field.mouseEnabled = false;
			field.multiline = true;
			field.wordWrap = true;
			field.defaultTextFormat = new TextFormat('_sans', 14, 0xFFFFFF);
			field.background = true;
			field.backgroundColor = 0x000000;
			field.alpha = 0.85;
			field.x = 6;
			field.y = 26;
			Lib.current.stage.addEventListener(Event.ENTER_FRAME, onFrame);
			lastTime = haxe.Timer.stamp();
		}
		if (field.parent == null) Lib.current.stage.addChild(field);
		lines.push({text: msg, color: color, time: lifetime});
		while (lines.length > MAX_LINES) lines.shift();
		redraw();
	}

	static function onFrame(_)
	{
		var now:Float = haxe.Timer.stamp();
		var dt:Float = now - lastTime;
		lastTime = now;
		if (lines.length == 0) return;
		var changed:Bool = false;
		for (l in lines.copy())
		{
			l.time -= dt;
			if (l.time <= 0)
			{
				lines.remove(l);
				changed = true;
			}
		}
		if (changed) redraw();
		// keep it above everything (other children get added over time)
		if (field.parent != null && field.parent.getChildIndex(field) != field.parent.numChildren - 1)
			field.parent.setChildIndex(field, field.parent.numChildren - 1);
	}

	static function redraw()
	{
		field.visible = lines.length > 0;
		field.width = Lib.current.stage.stageWidth - 12;
		field.text = '';
		for (l in lines)
		{
			var start:Int = field.text.length;
			field.appendText(l.text + '\n');
			field.setTextFormat(new TextFormat('_sans', 14, l.color), start, field.text.length);
		}
		field.height = field.textHeight + 6;
	}

	// Removes everything shown.
	public static function clear()
	{
		lines = [];
		if (field != null) redraw();
	}
}
