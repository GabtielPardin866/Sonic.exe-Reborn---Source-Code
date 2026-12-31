package scripting.abstracts;

import flixel.util.FlxColor as Color;

// `FlxColor` for scripts. Colors are plain Ints at runtime, so use the functions here
// instead of the abstract getters: `FlxColor.getRed(c)` instead of `c.red`.
@:build(scripting.AbstractMacro.copyValues("flixel.util.FlxColor"))
class FlxColor
{
	public static function fromRGB(red:Int, green:Int, blue:Int, alpha:Int = 255):Int
		return Color.fromRGB(red, green, blue, alpha);

	public static function fromRGBFloat(red:Float, green:Float, blue:Float, alpha:Float = 1):Int
		return Color.fromRGBFloat(red, green, blue, alpha);

	public static function fromHSB(hue:Float, sat:Float, brt:Float, alpha:Float = 1):Int
		return Color.fromHSB(hue, sat, brt, alpha);

	public static function fromHSL(hue:Float, sat:Float, light:Float, alpha:Float = 1):Int
		return Color.fromHSL(hue, sat, light, alpha);

	public static function fromInt(value:Int):Int
		return value;

	public static function fromString(str:String):Null<Int>
		return Color.fromString(str);

	public static function interpolate(color1:Int, color2:Int, factor:Float = 0.5):Int
		return Color.interpolate(color1, color2, factor);

	public static function gradient(color1:Int, color2:Int, steps:Int, ?ease:Float->Float):Array<Int>
		return [for (c in Color.gradient(color1, color2, steps, ease)) (c : Int)];

	public static function multiply(lhs:Int, rhs:Int):Int
		return Color.multiply(lhs, rhs);

	public static function add(lhs:Int, rhs:Int):Int
		return Color.add(lhs, rhs);

	public static function subtract(lhs:Int, rhs:Int):Int
		return Color.subtract(lhs, rhs);

	public static function getRed(c:Int):Int return (c : Color).red;
	public static function getGreen(c:Int):Int return (c : Color).green;
	public static function getBlue(c:Int):Int return (c : Color).blue;
	public static function getAlpha(c:Int):Int return (c : Color).alpha;
	public static function getRedFloat(c:Int):Float return (c : Color).redFloat;
	public static function getGreenFloat(c:Int):Float return (c : Color).greenFloat;
	public static function getBlueFloat(c:Int):Float return (c : Color).blueFloat;
	public static function getAlphaFloat(c:Int):Float return (c : Color).alphaFloat;
	public static function getHue(c:Int):Float return (c : Color).hue;
	public static function getSaturation(c:Int):Float return (c : Color).saturation;
	public static function getBrightness(c:Int):Float return (c : Color).brightness;
	public static function getLightness(c:Int):Float return (c : Color).lightness;

	public static function getDarkened(c:Int, factor:Float = 0.2):Int return (c : Color).getDarkened(factor);
	public static function getLightened(c:Int, factor:Float = 0.2):Int return (c : Color).getLightened(factor);
	public static function getInverted(c:Int):Int return (c : Color).getInverted();
	public static function getComplementHarmony(c:Int):Int return (c : Color).getComplementHarmony();

	public static function setAlpha(c:Int, alpha:Int):Int
	{
		var col:Color = c;
		col.alpha = alpha;
		return col;
	}

	public static function setAlphaFloat(c:Int, alpha:Float):Int
	{
		var col:Color = c;
		col.alphaFloat = alpha;
		return col;
	}

	public static function toHexString(c:Int, alpha:Bool = true, prefix:Bool = true):String
		return (c : Color).toHexString(alpha, prefix);

	public static function toWebString(c:Int):String
		return (c : Color).toWebString();
}
