package scripting;

import haxe.io.Path;
#if sys
import sys.FileSystem;
import sys.io.File;
#end

using StringTools;

// Finds script files.
// Search order: current mod folder, global mods, `mods/`, then `assets/`.
class ScriptPaths
{
	public static var extensions:Array<String> = ["hx", "hscript", "hsc", "hxs"];

	// Every root folder scripts are looked for in, most important first.
	public static function roots():Array<String>
	{
		var list:Array<String> = [];
		#if MODS_ALLOWED
		if (Paths.currentModDirectory != null && Paths.currentModDirectory.length > 0)
			list.push('mods/' + Paths.currentModDirectory + '/');
		for (mod in Paths.getGlobalMods())
		{
			var dir:String = 'mods/' + mod + '/';
			if (!list.contains(dir)) list.push(dir);
		}
		list.push('mods/');
		#end
		list.push('assets/');
		return list;
	}

	public static inline function isScript(file:String):Bool
		return extensions.contains(Path.extension(file).toLowerCase());

	// Full path of a script, or null.
	// `key` can have an extension or not: `data/states/MainMenuState` finds `data/states/MainMenuState.hx`.
	public static function script(key:String):String
	{
		if (key == null || key.length == 0) return null;
		key = key.replace('\\', '/');
		#if sys
		if (isScript(key) && FileSystem.exists(key)) return key; // already a full path

		var hasExt:Bool = isScript(key);
		for (root in roots())
		{
			if (hasExt)
			{
				if (FileSystem.exists(root + key)) return root + key;
			}
			else
			{
				for (ext in extensions)
					if (FileSystem.exists(root + key + '.' + ext)) return root + key + '.' + ext;
			}
		}
		#end
		return null;
	}

	// Full path of any file (not only scripts), or null.
	public static function file(key:String):String
	{
		#if sys
		if (FileSystem.exists(key)) return key;
		for (root in roots())
			if (FileSystem.exists(root + key)) return root + key;
		#end
		return null;
	}

	// Every script inside a folder, from all the roots.
	// If two roots have a file with the same name, only the most important one is used.
	public static function folderScripts(folder:String, recursive:Bool = false):Array<String>
	{
		var found:Array<String> = [];
		#if sys
		if (!folder.endsWith('/')) folder += '/';
		var names:Map<String, Bool> = [];
		for (root in roots())
		{
			var dir:String = root + folder;
			if (!FileSystem.exists(dir) || !FileSystem.isDirectory(dir)) continue;
			collect(dir, '', recursive, names, found);
		}
		#end
		return found;
	}

	#if sys
	static function collect(dir:String, rel:String, recursive:Bool, names:Map<String, Bool>, found:Array<String>)
	{
		var files:Array<String> = FileSystem.readDirectory(dir);
		files.sort(function(a, b) return Reflect.compare(a.toLowerCase(), b.toLowerCase()));
		for (f in files)
		{
			var full:String = dir + f;
			if (FileSystem.isDirectory(full))
			{
				if (recursive) collect(full + '/', rel + f + '/', true, names, found);
				continue;
			}
			if (!isScript(f) || names.exists(rel + f)) continue;
			names.set(rel + f, true);
			found.push(full);
		}
	}
	#end

	public static function getText(path:String):String
	{
		#if sys
		if (path != null && FileSystem.exists(path)) return File.getContent(path);
		#end
		if (path != null && openfl.utils.Assets.exists(path)) return openfl.utils.Assets.getText(path);
		return null;
	}
}
