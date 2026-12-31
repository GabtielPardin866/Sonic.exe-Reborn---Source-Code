package scripting;

using StringTools;

// Reads `data/config/flags.ini`:
//
// ```ini
// [StateRedirects]
// MainMenuState=MyMainMenu        ; opens data/states/MyMainMenu.hx instead of the main menu
//
// [Flags]
// DEFAULT_TRANSITION_SCRIPT=data/transitions/slide
// DEFAULT_PAUSE_SCRIPT=data/scripts/pause
// DEFAULT_GAMEOVER_SCRIPT=data/scripts/gameover
// DEFAULT_HUD_SCRIPT=data/huds/myHud
// ALLOW_DEV_RELOAD=true
// ```
//
// Anything else in `[Flags]` ends up in `ModFlags.customFlags` for your own scripts.
class ModFlags
{
	// State class name -> ModState script name (or another class path).
	public static var MOD_REDIRECT_STATES:Map<String, String> = [];

	public static var DEFAULT_TRANSITION_SCRIPT:String = '';
	public static var DEFAULT_PAUSE_SCRIPT:String = '';
	public static var DEFAULT_GAMEOVER_SCRIPT:String = '';
	public static var DEFAULT_HUD_SCRIPT:String = '';
	// F5 reloads the current state, SHIFT + F5 the global scripts.
	public static var ALLOW_DEV_RELOAD:Bool = true;
	public static var DISABLE_TRANSITIONS:Bool = false;
	public static var SHOW_SCRIPT_ERRORS:Bool = true;
	public static var SHOW_SCRIPT_TRACES:Bool = false;

	public static var customFlags:Map<String, String> = [];

	public static function reload()
	{
		MOD_REDIRECT_STATES = [];
		DEFAULT_TRANSITION_SCRIPT = DEFAULT_PAUSE_SCRIPT = DEFAULT_GAMEOVER_SCRIPT = DEFAULT_HUD_SCRIPT = '';
		ALLOW_DEV_RELOAD = true;
		DISABLE_TRANSITIONS = false;
		SHOW_SCRIPT_ERRORS = true;
		SHOW_SCRIPT_TRACES = false;
		customFlags = [];

		// least important first, so the current mod wins
		var roots:Array<String> = ScriptPaths.roots();
		roots.reverse();
		for (root in roots)
		{
			var text:String = ScriptPaths.getText(root + 'data/config/flags.ini');
			if (text != null) parse(text);
		}

		ScriptLog.showErrors = SHOW_SCRIPT_ERRORS;
		ScriptLog.showTraces = SHOW_SCRIPT_TRACES;
		MusicBeatTransition.script = DEFAULT_TRANSITION_SCRIPT;
	}

	public static function parse(text:String)
	{
		var section:String = '';
		for (raw in text.split('\n'))
		{
			var line:String = raw.trim();
			var comment:Int = line.indexOf(';');
			if (comment == 0 || line.startsWith('#')) continue;
			if (comment > 0) line = line.substr(0, comment).trim();
			if (line.length == 0) continue;

			if (line.startsWith('[') && line.endsWith(']'))
			{
				section = line.substring(1, line.length - 1).trim();
				continue;
			}

			var eq:Int = line.indexOf('=');
			if (eq < 1) continue;
			var key:String = line.substr(0, eq).trim();
			var value:String = line.substr(eq + 1).trim();
			if (value.length > 1 && value.startsWith('"') && value.endsWith('"')) value = value.substring(1, value.length - 1);

			switch (section)
			{
				case 'StateRedirects', 'StateRedirects.force':
					MOD_REDIRECT_STATES.set(key, value);
				case 'Flags', 'Common', 'Global', '':
					setFlag(key, value);
				default:
					customFlags.set('$section.$key', value);
			}
		}
	}

	static function setFlag(key:String, value:String)
	{
		var b:Bool = value.toLowerCase() == 'true' || value == '1';
		switch (key)
		{
			case 'DEFAULT_TRANSITION_SCRIPT': DEFAULT_TRANSITION_SCRIPT = value;
			case 'DEFAULT_PAUSE_SCRIPT': DEFAULT_PAUSE_SCRIPT = value;
			case 'DEFAULT_GAMEOVER_SCRIPT': DEFAULT_GAMEOVER_SCRIPT = value;
			case 'DEFAULT_HUD_SCRIPT': DEFAULT_HUD_SCRIPT = value;
			case 'ALLOW_DEV_RELOAD': ALLOW_DEV_RELOAD = b;
			case 'DISABLE_TRANSITIONS': DISABLE_TRANSITIONS = b;
			case 'SHOW_SCRIPT_ERRORS': SHOW_SCRIPT_ERRORS = b;
			case 'SHOW_SCRIPT_TRACES': SHOW_SCRIPT_TRACES = b;
			case 'TITLE', 'MOD_NAME', 'NAME':
				if (value.length > 0) lime.app.Application.current.window.title = value;
			default:
				customFlags.set(key, value);
		}
	}
}
