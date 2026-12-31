package scripting.abstracts;

// `BlendMode` for scripts: `sprite.blend = BlendMode.ADD`.
@:build(scripting.AbstractMacro.copyValues("openfl.display.BlendMode"))
class BlendMode
{
	public static function fromString(s:String):Dynamic
	{
		var v:openfl.display.BlendMode = s;
		return v;
	}
}
