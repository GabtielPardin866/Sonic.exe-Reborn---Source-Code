package scripting;

import flixel.addons.display.FlxRuntimeShader;
import openfl.display.BitmapData;
import openfl.display.ShaderInput;
import openfl.display.ShaderParameter;
import openfl.display.ShaderParameterType;

// Shader loaded from `shaders/<name>.frag` (and `shaders/<name>.vert` if it exists).
// Uniforms can be set and read like normal fields:
//
// ```haxe
// var wave = new CustomShader("wave");
// FlxG.camera.setFilters([new ShaderFilter(wave)]);
// function update(elapsed) wave.iTime += elapsed;
// ```
class CustomShader extends FlxRuntimeShader implements hscript.IHScriptCustomBehaviour
{
	public var shaderName:String;

	public function new(name:String, glslVersion:Int = 120)
	{
		shaderName = name;
		var frag:String = ScriptPaths.getText(ScriptPaths.file('shaders/$name.frag'));
		var vert:String = ScriptPaths.getText(ScriptPaths.file('shaders/$name.vert'));
		if (frag == null && vert == null) ScriptLog.error('CustomShader: shaders/$name.frag not found');
		super(frag, vert, glslVersion);
	}

	public function hget(name:String):Dynamic
	{
		if (Reflect.hasField(this, name) || Type.getInstanceFields(Type.getClass(this)).contains(name))
			return Reflect.getProperty(this, name);

		var param:Dynamic = data != null ? Reflect.field(data, name) : null;
		if (param == null) return null;
		if (param is ShaderInput) return cast(param, ShaderInput<BitmapData>).input;
		var p:ShaderParameter<Dynamic> = cast param;
		if (p.value == null) return null;
		return p.value.length == 1 ? p.value[0] : p.value;
	}

	public function hset(name:String, val:Dynamic):Dynamic
	{
		if (Reflect.hasField(this, name) || Type.getInstanceFields(Type.getClass(this)).contains(name))
		{
			Reflect.setProperty(this, name, val);
			return val;
		}

		var param:Dynamic = data != null ? Reflect.field(data, name) : null;
		if (param == null)
		{
			ScriptLog.warn('CustomShader $shaderName: no uniform called "$name"');
			return val;
		}
		if (param is ShaderInput)
		{
			cast(param, ShaderInput<BitmapData>).input = val;
			return val;
		}

		var p:ShaderParameter<Dynamic> = cast param;
		var list:Array<Dynamic> = (val is Array) ? val : [val];
		switch (p.type)
		{
			case BOOL, BOOL2, BOOL3, BOOL4:
				p.value = [for (v in list) v == true || v == 1];
			case INT, INT2, INT3, INT4:
				p.value = [for (v in list) Std.int(v)];
			default:
				p.value = [for (v in list) (v : Float)];
		}
		return val;
	}
}
