package scripting;

import flixel.FlxG;

// Variables every script starts with, and the import redirects that let
// scripts written for Codename Engine (`import funkin.game.PlayState` etc.) run here.
class ScriptDefaults
{
	static var cache:Map<String, Dynamic> = null;

	public static function variables():Map<String, Dynamic>
	{
		if (cache == null) cache = build();
		var vars:Map<String, Dynamic> = cache.copy();
		var curState:flixel.FlxState = FlxG.game != null ? FlxG.state : null;
		vars.set('state', curState);
		if (lime.app.Application.current != null) vars.set('window', lime.app.Application.current.window);
		if (PlayState.instance != null && curState == PlayState.instance) vars.set('game', PlayState.instance);
		return vars;
	}

	static function build():Map<String, Dynamic>
	{
		return [
			// haxe
			"Std" => Std,
			"Math" => Math,
			"Reflect" => Reflect,
			"StringTools" => StringTools,
			"Json" => haxe.Json,
			"Xml" => Xml,
			"Type" => Type,
			"Date" => Date,
			"DateTools" => DateTools,
			"Lambda" => Lambda,
			"EReg" => EReg,
			#if sys
			"Sys" => Sys,
			"File" => sys.io.File,
			"FileSystem" => sys.FileSystem,
			#end

			// openfl / lime
			"BlendMode" => scripting.abstracts.BlendMode,
			"Assets" => openfl.utils.Assets,
			"Application" => lime.app.Application,
			"Lib" => openfl.Lib,
			"ShaderFilter" => openfl.filters.ShaderFilter,
			"BitmapData" => openfl.display.BitmapData,
			"Main" => Main,

			// flixel
			"FlxG" => FlxG,
			"FlxSprite" => flixel.FlxSprite,
			"FlxBasic" => flixel.FlxBasic,
			"FlxObject" => flixel.FlxObject,
			"FlxCamera" => flixel.FlxCamera,
			"FlxState" => flixel.FlxState,
			"FlxSubState" => flixel.FlxSubState,
			"FlxEase" => flixel.tweens.FlxEase,
			"FlxTween" => flixel.tweens.FlxTween,
			"FlxSound" => flixel.system.FlxSound,
			"FlxAssets" => flixel.system.FlxAssets,
			"FlxMath" => flixel.math.FlxMath,
			"FlxAngle" => flixel.math.FlxAngle,
			"FlxRect" => flixel.math.FlxRect,
			"FlxGroup" => flixel.group.FlxGroup,
			"FlxTypedGroup" => flixel.group.FlxGroup.FlxTypedGroup,
			"FlxSpriteGroup" => flixel.group.FlxSpriteGroup,
			"FlxText" => flixel.text.FlxText,
			"FlxTextBorderStyle" => flixel.text.FlxText.FlxTextBorderStyle,
			"FlxTypeText" => flixel.addons.text.FlxTypeText,
			"FlxTimer" => flixel.util.FlxTimer,
			"FlxGradient" => flixel.util.FlxGradient,
			"FlxSave" => flixel.util.FlxSave,
			"FlxSort" => flixel.util.FlxSort,
			"FlxStringUtil" => flixel.util.FlxStringUtil,
			"FlxTrail" => flixel.addons.effects.FlxTrail,
			"FlxBackdrop" => flixel.addons.display.FlxBackdrop,
			"FlxFlicker" => flixel.effects.FlxFlicker,
			"FlxAtlasFrames" => flixel.graphics.frames.FlxAtlasFrames,
			"FlxPoint" => flixel.math.FlxPoint,
			"FlxAxes" => flixel.util.FlxAxes,
			"FlxColor" => scripting.abstracts.FlxColor,
			"FlxTextAlign" => scripting.abstracts.FlxTextAlign,
			"FlxKey" => scripting.abstracts.FlxKey,

			// engine
			"engine" => {name: "Psych Engine", version: MainMenuState.psychEngineVersion, codenameCompat: true},
			"ModState" => ModState,
			"ModSubState" => ModSubState,
			"MusicBeatState" => MusicBeatState,
			"MusicBeatSubstate" => MusicBeatSubstate,
			"MusicBeatTransition" => MusicBeatTransition,
			"GlobalScript" => GlobalScript,
			"ModFlags" => ModFlags,
			"PlayState" => PlayState,
			"GameOverSubstate" => GameOverSubstate,
			"PauseSubState" => PauseSubState,
			"PauseSubstate" => PauseSubState,
			"HealthIcon" => HealthIcon,
			"Note" => Note,
			"StrumNote" => StrumNote,
			"Strum" => StrumNote,
			"NoteSplash" => NoteSplash,
			"Character" => Character,
			"Boyfriend" => Character,
			"BGSprite" => BGSprite,
			"FreeplayState" => FreeplayState,
			"MainMenuState" => MainMenuState,
			"StoryMenuState" => StoryMenuState,
			"TitleState" => TitleState,
			"CreditsState" => CreditsState,
			"LoadingState" => LoadingState,
			"Options" => ClientPrefs,
			"ClientPrefs" => ClientPrefs,
			"Paths" => Paths,
			"Conductor" => Conductor,
			"CoolUtil" => CoolUtil,
			"Highscore" => Highscore,
			"Song" => Song,
			"WeekData" => WeekData,
			"Alphabet" => Alphabet,
			"CustomShader" => CustomShader,
			"FunkinShader" => CustomShader,
			"FlxRuntimeShader" => flixel.addons.display.FlxRuntimeShader,
			"FunkinSprite" => flixel.FlxSprite,
			"FunkinText" => flixel.text.FlxText,
			"Script" => Script,
			"HScript" => HScript,
			"ScriptPack" => ScriptPack,

			// psych lua style return values
			"Function_Stop" => FunkinLua.Function_Stop,
			"Function_Continue" => FunkinLua.Function_Continue,
			"Function_StopLua" => FunkinLua.Function_StopLua
		];
	}

	// Class paths used by Codename Engine scripts, pointed to the classes of this engine.
	public static function importRedirects():Map<String, String>
	{
		var r:Map<String, String> = [
			"funkin.game.PlayState" => "PlayState",
			"funkin.game.Character" => "Character",
			"funkin.game.Note" => "Note",
			"funkin.game.Strum" => "StrumNote",
			"funkin.game.HealthIcon" => "HealthIcon",
			"funkin.game.GameOverSubstate" => "GameOverSubstate",
			"funkin.game.cutscenes.VideoCutscene" => "PlayState",
			"funkin.menus.MainMenuState" => "MainMenuState",
			"funkin.menus.FreeplayState" => "FreeplayState",
			"funkin.menus.StoryMenuState" => "StoryMenuState",
			"funkin.menus.TitleState" => "TitleState",
			"funkin.menus.PauseSubState" => "PauseSubState",
			"funkin.menus.credits.CreditsMain" => "CreditsState",
			"funkin.menus.ui.Alphabet" => "Alphabet",
			"funkin.options.Options" => "ClientPrefs",
			"funkin.options.OptionsMenu" => "options.OptionsState",
			"funkin.backend.MusicBeatState" => "MusicBeatState",
			"funkin.backend.MusicBeatSubstate" => "MusicBeatSubstate",
			"funkin.backend.MusicBeatTransition" => "scripting.MusicBeatTransition",
			"funkin.backend.FunkinSprite" => "flixel.FlxSprite",
			"funkin.backend.FunkinText" => "flixel.text.FlxText",
			"funkin.backend.assets.Paths" => "Paths",
			"funkin.backend.system.Conductor" => "Conductor",
			"funkin.backend.system.Main" => "Main",
			"funkin.backend.utils.CoolUtil" => "CoolUtil",
			"funkin.backend.shaders.CustomShader" => "scripting.CustomShader",
			"funkin.backend.shaders.FunkinShader" => "scripting.CustomShader",
			"funkin.backend.scripting.Script" => "scripting.Script",
			"funkin.backend.scripting.HScript" => "scripting.HScript",
			"funkin.backend.scripting.ScriptPack" => "scripting.ScriptPack",
			"funkin.backend.scripting.ModState" => "scripting.ModState",
			"funkin.backend.scripting.ModSubState" => "scripting.ModSubState",
			"funkin.backend.scripting.GlobalScript" => "scripting.GlobalScript",
			// flixel 5 names used by newer scripts
			"flixel.sound.FlxSound" => "flixel.system.FlxSound",
			"flixel.sound.FlxSoundGroup" => "flixel.system.FlxSoundGroup",
			"flixel.util.FlxColor" => "scripting.abstracts.FlxColor",
			"flixel.text.FlxText.FlxTextAlign" => "scripting.abstracts.FlxTextAlign",
			"flixel.input.keyboard.FlxKey" => "scripting.abstracts.FlxKey",
			"openfl.display.BlendMode" => "scripting.abstracts.BlendMode"
		];

		var events:Array<String> = [
			"CancellableEvent", "StateEvent", "ResizeEvent", "DrawEvent", "NameEvent", "AmountEvent",
			"MenuChangeEvent", "SelectEvent", "PauseCreationEvent", "TransitionCreationEvent", "CountdownEvent",
			"CamMoveEvent", "EventGameEvent", "GameOverEvent", "NoteCreationEvent", "StrumCreationEvent",
			"NoteHitEvent", "NoteMissEvent", "HudCreationEvent"
		];
		var codenameFolders:Array<String> = ["", "note.", "gameplay.", "menu.", "menu.pause.", "menu.freeplay."];
		for (e in events)
			for (folder in codenameFolders)
				r.set('funkin.backend.scripting.events.$folder$e', 'scripting.events.$e');
		r.set("funkin.backend.scripting.events.menu.freeplay.FreeplaySongSelectEvent", "scripting.events.SelectEvent");
		return r;
	}

	// Values usable in `#if` inside scripts.
	public static function defines():Map<String, Dynamic>
	{
		return [
			"PSYCH_ENGINE" => true,
			"CODENAME_ENGINE" => true,
			"SOFTCODED_STATES" => true,
			"GLOBAL_SCRIPT" => true,
			#if MODS_ALLOWED "MODS_ALLOWED" => true, #end
			#if LUA_ALLOWED "LUA_ALLOWED" => true, #end
			#if VIDEOS_ALLOWED "VIDEOS_ALLOWED" => true, "VIDEO_CUTSCENES" => true, #end
			#if desktop "desktop" => true, #end
			#if windows "windows" => true, #end
			#if linux "linux" => true, #end
			#if mac "mac" => true, #end
			#if sys "sys" => true, #end
			#if cpp "cpp" => true, #end
			#if debug "debug" => true, #end
			"flixel" => "4.11.0"
		];
	}
}
