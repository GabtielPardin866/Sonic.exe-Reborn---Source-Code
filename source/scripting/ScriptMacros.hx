package scripting;

#if macro
import haxe.macro.Compiler;
import haxe.macro.Context;

// Compiles in whole packages that the game itself never references,
// so scripts can still `import` them (DCE would drop them otherwise).
class ScriptMacros
{
	public static function includeScriptableClasses()
	{
		var packages:Array<String> = [
			// flixel
			"flixel.util", "flixel.tweens", "flixel.text", "flixel.math", "flixel.group",
			"flixel.graphics", "flixel.effects", "flixel.animation", "flixel.path", "flixel.ui",
			"flixel.input.keyboard", "flixel.input.mouse", "flixel.input.gamepad",
			// flixel-addons
			"flixel.addons.display", "flixel.addons.effects", "flixel.addons.text",
			"flixel.addons.transition", "flixel.addons.util",
			// openfl
			"openfl.filters", "openfl.utils",
			// haxe
			"DateTools", "EReg", "Lambda", "StringBuf", "haxe.crypto", "haxe.ds",
			// game
			"scripting", "options", "editors"
		];

		var excluded:Array<String> = [
			"flixel.addons.display.FlxNestedSprite",
			"flixel.addons.effects.chainable",
			"flixel.util.FlxPool",
			"flixel.system.macros",
			"scripting.ScriptMacros"
		];

		for (pack in packages)
			Compiler.include(pack, true, excluded);
	}
}
#end
