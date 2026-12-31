package scripting.abstracts;

// `FlxKey` for scripts: `FlxKey.SPACE`, `FlxKey.fromString("A")`.
@:build(scripting.AbstractMacro.copyValues("flixel.input.keyboard.FlxKey"))
class FlxKey
{
	public static function fromString(s:String):Int
		return flixel.input.keyboard.FlxKey.fromString(s);

	public static function toString(key:Int):String
	{
		var k:flixel.input.keyboard.FlxKey = key;
		return k.toString();
	}
}
