package scripting;

import Section.SwagSection;
import Song.SwagSong;
import haxe.Json;
import haxe.io.Path;
#if sys
import sys.FileSystem;
import sys.io.File;
#end

using StringTools;

// Codename Engine song folders:
//
// ```
// songs/<song>/
//     meta.json              name, bpm, difficulties, icon, color... (created automatically when missing)
//     charts/<difficulty>.json
//     song/Inst.ogg
//     song/Voices.ogg        (optional)
//     events.json            (optional, events shared by every difficulty)
//     scripts/*.hx
// ```
//
// Charts can be in Codename format (`strumLines`) or Psych format (`{"song": {...}}`).
// Codename charts are turned into a Psych `SwagSong` when the song loads, so everything else
// (Lua scripts, the chart editor, note types) keeps working.
class CodenameChart
{
	// Events PlayState runs itself. Their params travel as JSON in value1, with `PARAMS_TAG` in value2.
	public static var NATIVE_EVENTS:Array<String> = [
		'HScript Call', 'Camera Position', 'Camera Zoom', 'Camera Flash', 'Camera Bop', 'Camera Modulo Change', 'Alt Animation Toggle'
	];
	public static inline var PARAMS_TAG:String = '#cne-params';

	static var DIFF_ORDER:Array<String> = ['easy', 'normal', 'hard', 'erect', 'nightmare'];

	// ---------- paths ----------

	// Every folder a song can live in, most important first.
	public static function roots():Array<String>
	{
		var list:Array<String> = ScriptPaths.roots();
		#if MODS_ALLOWED
		for (mod in Paths.getModDirectories())
		{
			var dir:String = 'mods/' + mod + '/';
			if (!list.contains(dir)) list.insert(list.length - 2, dir);
		}
		#end
		return list;
	}

	// `songs/<song>/` folder that has a Codename layout (a `charts` folder), or null.
	public static function songDir(song:String):String
	{
		#if sys
		var key:String = Paths.formatToSongPath(song);
		for (root in roots())
		{
			for (name in [key, song])
			{
				var dir:String = root + 'songs/' + name + '/';
				if (FileSystem.exists(dir + 'charts') && FileSystem.isDirectory(dir + 'charts')) return dir;
			}
		}
		#end
		return null;
	}

	// `<song>/song/Inst` when the song uses the Codename layout, `<song>/Inst` otherwise.
	public static function audioKey(song:String, file:String):String
	{
		var key:String = Paths.formatToSongPath(song);
		#if sys
		for (root in roots())
			for (name in [key, song])
				if (FileSystem.exists(root + 'songs/' + name + '/song/' + file + '.' + Paths.SOUND_EXT))
					return name + '/song/' + file;
		#end
		return key + '/' + file;
	}

	// ---------- loading ----------

	// Loads `songs/<folder>/charts/<difficulty>.json` if it exists.
	// `jsonInput` is what Psych asks for (`bopeebo`, `bopeebo-hard`...), the difficulty is taken from it.
	public static function tryLoad(jsonInput:String, folder:String):SwagSong
	{
		#if sys
		var dir:String = songDir(folder);
		if (dir == null) return null;

		var key:String = Paths.formatToSongPath(folder);
		var input:String = Paths.formatToSongPath(jsonInput);
		var diff:String = input.startsWith(key) ? input.substr(key.length) : input;
		if (diff.startsWith('-')) diff = diff.substr(1);
		if (diff.length == 0) diff = 'normal';

		var file:String = findChart(dir, diff);
		if (file == null) return null;

		var data:Dynamic = Json.parse(File.getContent(file));
		if (data.song != null && Reflect.isObject(data.song) && !(data.song is String))
		{
			// psych chart inside a codename folder
			var song:SwagSong = cast data.song;
			if (song.song == null) song.song = key;
			return song;
		}
		var meta:Dynamic = loadMeta(dir, key);
		return convert(data, meta, key, dir);
		#else
		return null;
		#end
	}

	static function findChart(dir:String, diff:String):String
	{
		#if sys
		if (FileSystem.exists(dir + 'charts/' + diff + '.json')) return dir + 'charts/' + diff + '.json';
		for (f in FileSystem.readDirectory(dir + 'charts'))
			if (f.toLowerCase() == diff.toLowerCase() + '.json') return dir + 'charts/' + f;
		#end
		return null;
	}

	// Reads `meta.json`, creating it when it doesn't exist.
	public static function loadMeta(dir:String, song:String):Dynamic
	{
		#if sys
		var path:String = dir + 'meta.json';
		if (FileSystem.exists(path))
		{
			try
			{
				var meta:Dynamic = Json.parse(File.getContent(path));
				if (meta.difficulties == null) meta.difficulties = chartDifficulties(dir);
				if (meta.name == null) meta.name = song;
				return meta;
			}
			catch (e:Dynamic)
				ScriptLog.error('$path: $e');
		}
		return createMeta(dir, song);
		#else
		return {name: song};
		#end
	}

	// Difficulties found in `charts/`, in the usual order.
	public static function chartDifficulties(dir:String):Array<String>
	{
		var list:Array<String> = [];
		#if sys
		if (FileSystem.exists(dir + 'charts'))
			for (f in FileSystem.readDirectory(dir + 'charts'))
				if (f.toLowerCase().endsWith('.json')) list.push(Path.withoutExtension(f));
		#end
		list.sort(function(a, b)
		{
			var ia:Int = DIFF_ORDER.indexOf(a.toLowerCase()), ib:Int = DIFF_ORDER.indexOf(b.toLowerCase());
			if (ia < 0) ia = 99;
			if (ib < 0) ib = 99;
			return ia != ib ? ia - ib : Reflect.compare(a, b);
		});
		return list;
	}

	// Builds a `meta.json` from what the folder has (first chart, audio files) and saves it.
	public static function createMeta(dir:String, song:String):Dynamic
	{
		var diffs:Array<String> = chartDifficulties(dir);
		var meta:Dynamic = {
			name: song,
			displayName: [for (w in song.split('-')) w.length > 0 ? w.charAt(0).toUpperCase() + w.substr(1) : w].join(' '),
			bpm: 100,
			icon: 'face',
			color: '#FFFFFF',
			difficulties: diffs,
			needsVoices: false,
			coopAllowed: false,
			opponentModeAllowed: false
		};
		#if sys
		meta.needsVoices = FileSystem.exists(dir + 'song/Voices.' + Paths.SOUND_EXT);
		if (diffs.length > 0)
		{
			try
			{
				var chart:Dynamic = Json.parse(File.getContent(dir + 'charts/' + diffs[0] + '.json'));
				if (chart.song != null && Reflect.isObject(chart.song) && !(chart.song is String))
				{
					if (chart.song.bpm != null) meta.bpm = chart.song.bpm;
					if (chart.song.player2 != null) meta.icon = iconOf(chart.song.player2);
				}
				else
				{
					if (chart.meta != null)
						for (field in Reflect.fields(chart.meta))
							if (field != 'name' && field != 'difficulties') Reflect.setField(meta, field, Reflect.field(chart.meta, field));
					var lines:Array<Dynamic> = chart.strumLines;
					if (lines != null)
						for (line in lines)
							if (line.type == 0 && line.characters != null && line.characters.length > 0)
							{
								meta.icon = iconOf(line.characters[0]);
								break;
							}
				}
			}
			catch (e:Dynamic) {}
		}
		try
		{
			File.saveContent(dir + 'meta.json', orderedJson(meta));
			trace('created ${dir}meta.json');
		}
		catch (e:Dynamic)
			ScriptLog.warn('could not write ${dir}meta.json: $e');
		#end
		return meta;
	}

	static var META_ORDER:Array<String> = [
		'name', 'displayName', 'bpm', 'beatsPerMeasure', 'stepsPerBeat', 'icon', 'color', 'difficulties', 'needsVoices', 'coopAllowed', 'opponentModeAllowed'
	];

	// JSON with the usual meta.json field order.
	static function orderedJson(meta:Dynamic):String
	{
		var fields:Array<String> = Reflect.fields(meta);
		fields.sort(function(a, b)
		{
			var ia:Int = META_ORDER.indexOf(a), ib:Int = META_ORDER.indexOf(b);
			if (ia < 0) ia = 99;
			if (ib < 0) ib = 99;
			return ia != ib ? ia - ib : Reflect.compare(a, b);
		});
		var lines:Array<String> = [for (f in fields) '\t' + Json.stringify(f) + ': ' + Json.stringify(Reflect.field(meta, f))];
		return '{\n' + lines.join(',\n') + '\n}\n';
	}

	static function iconOf(character:String):String
	{
		var path:String = ScriptPaths.file('characters/' + character + '.json');
		if (path != null)
		{
			try
			{
				var json:Dynamic = Json.parse(ScriptPaths.getText(path));
				if (json.healthicon != null) return json.healthicon;
			}
			catch (e:Dynamic) {}
		}
		return character;
	}

	// ---------- freeplay ----------

	// Songs with a Codename layout found in the mods: `{name, difficulties, mod, meta}`.
	public static function discover():Array<Dynamic>
	{
		var found:Array<Dynamic> = [];
		var seen:Array<String> = [];
		#if sys
		for (root in roots())
		{
			if (root == 'assets/') continue;
			var songsDir:String = root + 'songs/';
			if (!FileSystem.exists(songsDir) || !FileSystem.isDirectory(songsDir)) continue;
			for (name in FileSystem.readDirectory(songsDir))
			{
				var dir:String = songsDir + name + '/';
				var key:String = Paths.formatToSongPath(name);
				if (seen.contains(key) || !FileSystem.isDirectory(dir) || !FileSystem.exists(dir + 'charts')) continue;
				seen.push(key);
				var meta:Dynamic = loadMeta(dir, name);
				var diffs:Array<String> = meta.difficulties != null ? meta.difficulties : chartDifficulties(dir);
				if (diffs.length == 0) continue;
				var mod:String = root.startsWith('mods/') && root != 'mods/' ? root.substring(5, root.length - 1) : null;
				found.push({
					name: name,
					difficulties: [for (d in diffs) d.charAt(0).toUpperCase() + d.substr(1)],
					mod: mod,
					meta: meta
				});
			}
		}
		#end
		return found;
	}

	// ---------- conversion ----------

	// Turns a Codename chart into a Psych song.
	public static function convert(chart:Dynamic, meta:Dynamic, song:String, ?dir:String):SwagSong
	{
		var lines:Array<Dynamic> = chart.strumLines != null ? chart.strumLines : [];
		var noteTypes:Array<String> = chart.noteTypes != null ? chart.noteTypes : [];
		var chartMeta:Dynamic = chart.meta != null ? chart.meta : {};
		var bpm:Float = meta.bpm != null ? meta.bpm : (chartMeta.bpm != null ? chartMeta.bpm : 100);
		var beatsPerMeasure:Float = meta.beatsPerMeasure != null ? meta.beatsPerMeasure : 4;

		// characters
		var dad:String = 'dad', bf:String = 'bf', gf:String = 'gf';
		var lineSide:Array<Int> = []; // 0 = opponent side, 1 = player side
		var lineIsGf:Array<Bool> = [];
		var foundDad:Bool = false, foundBf:Bool = false, foundGf:Bool = false;
		var keyCount:Int = 4;
		for (line in lines)
		{
			var type:Int = line.type != null ? line.type : 0;
			var chars:Array<String> = line.characters != null ? line.characters : [];
			var pos:String = line.position != null ? (line.position : String).toLowerCase() : '';
			var isGf:Bool = pos == 'girlfriend' || pos == 'gf';
			lineIsGf.push(isGf);
			lineSide.push(type == 1 ? 1 : 0);
			if (line.keyCount != null && line.keyCount == 6) keyCount = 6;
			if (chars.length == 0) continue;
			if (isGf && !foundGf) { gf = chars[0]; foundGf = true; }
			else if (type == 1 && !foundBf) { bf = chars[0]; foundBf = true; }
			else if (type == 0 && !foundDad) { dad = chars[0]; foundDad = true; }
		}

		// events
		var events:Array<Dynamic> = chart.events != null ? chart.events.copy() : [];
		if (dir != null)
		{
			#if sys
			if (FileSystem.exists(dir + 'events.json'))
			{
				try
				{
					var extra:Dynamic = Json.parse(File.getContent(dir + 'events.json'));
					var list:Array<Dynamic> = extra.events != null ? extra.events : [];
					for (e in list) events.push(e);
				}
				catch (e:Dynamic) {}
			}
			#end
		}
		events.sort(function(a, b) return Reflect.compare(a.time, b.time));

		var camEvents:Array<Dynamic> = [for (e in events) if (e.name == 'Camera Movement') e];
		var bpmEvents:Array<Dynamic> = [for (e in events) if (e.name == 'BPM Change' && e.params != null && e.params.length > 0) e];

		// last thing that happens in the song
		var endTime:Float = 0;
		for (line in lines)
		{
			var notes:Array<Dynamic> = line.notes != null ? line.notes : [];
			for (n in notes)
			{
				var t:Float = n.time + (n.sLen != null ? n.sLen : 0);
				if (t > endTime) endTime = t;
			}
		}
		for (e in events) if (e.time > endTime) endTime = e.time;

		// sections: one per measure, cut early at camera moves and bpm changes
		var sections:Array<SwagSection> = [];
		var starts:Array<Float> = [];
		var t:Float = 0;
		var curBpm:Float = bpm;
		var camTarget:Int = 0;
		var camIndex:Int = 0, bpmIndex:Int = 0;
		var changed:Bool = false;
		while (camIndex < camEvents.length && camEvents[camIndex].time <= 10)
			camTarget = camEvents[camIndex++].params[0];
		while (bpmIndex < bpmEvents.length && bpmEvents[bpmIndex].time <= 10)
		{
			curBpm = bpmEvents[bpmIndex++].params[0];
			changed = curBpm != bpm;
		}
		if (changed) { bpm = curBpm; changed = false; }

		var guard:Int = 0;
		while (t <= endTime + 1 || sections.length == 0)
		{
			if (++guard > 20000) break;
			var stepMs:Float = 60000 / curBpm / 4;
			var end:Float = t + beatsPerMeasure * 4 * stepMs;
			if (camIndex < camEvents.length && camEvents[camIndex].time < end - 1) end = Math.max(camEvents[camIndex].time, t + stepMs);
			if (bpmIndex < bpmEvents.length && bpmEvents[bpmIndex].time < end - 1) end = Math.max(bpmEvents[bpmIndex].time, t + stepMs);
			var steps:Int = Std.int(Math.max(1, Math.round((end - t) / stepMs)));
			end = t + steps * stepMs;

			var target:Int = camTarget;
			sections.push({
				sectionNotes: [],
				sectionBeats: steps / 4,
				typeOfSection: 0,
				mustHitSection: target >= 0 && target < lineSide.length && lineSide[target] == 1,
				gfSection: target >= 0 && target < lineIsGf.length && lineIsGf[target],
				bpm: curBpm,
				changeBPM: changed,
				altAnim: false
			});
			starts.push(t);
			changed = false;
			t = end;

			while (camIndex < camEvents.length && camEvents[camIndex].time <= t + 1)
				camTarget = camEvents[camIndex++].params[0];
			while (bpmIndex < bpmEvents.length && bpmEvents[bpmIndex].time <= t + 1)
			{
				var nb:Float = bpmEvents[bpmIndex++].params[0];
				if (nb != curBpm) { curBpm = nb; changed = true; }
			}
		}

		// notes
		var si:Int = 0;
		for (index in 0...lines.length)
		{
			var line:Dynamic = lines[index];
			var notes:Array<Dynamic> = line.notes != null ? line.notes.copy() : [];
			notes.sort(function(a, b) return Reflect.compare(a.time, b.time));
			var player:Bool = lineSide[index] == 1;
			si = 0;
			for (n in notes)
			{
				while (si + 1 < starts.length && starts[si + 1] <= n.time) si++;
				var sec:SwagSection = sections[si];
				var id:Int = n.id != null ? n.id : 0;
				var data:Int = id + ((player == sec.mustHitSection) ? 0 : keyCount);
				var type:Int = n.type != null ? n.type : 0;
				var typeName:String = type > 0 && type - 1 < noteTypes.length ? noteTypes[type - 1] : '';
				if (typeName == '' && lineIsGf[index]) typeName = 'GF Sing';
				var note:Array<Dynamic> = [n.time, data, n.sLen != null ? n.sLen : 0];
				if (typeName != '') note.push(typeName);
				sec.sectionNotes.push(note);
			}
		}

		// events that psych understands get its names, everything else keeps its codename name
		var psychEvents:Array<Dynamic> = [];
		for (e in events)
		{
			var params:Array<Dynamic> = e.params != null ? e.params : [];
			var converted:Array<String> = convertEvent(e.name, params, lines, lineSide, lineIsGf, chart.scrollSpeed != null ? chart.scrollSpeed : 1, bpm);
			if (converted == null) continue;
			psychEvents.push([e.time, [converted]]);
		}

		var result:SwagSong = {
			song: song,
			notes: sections,
			events: psychEvents,
			bpm: bpm,
			needsVoices: meta.needsVoices != null ? meta.needsVoices : true,
			speed: chart.scrollSpeed != null ? chart.scrollSpeed : 1,
			player1: bf,
			player2: dad,
			gfVersion: gf,
			stage: chart.stage != null ? chart.stage : 'stage',
			arrowSkin: '',
			splashSkin: 'noteSplashes',
			validScore: true,
			keyCount: keyCount
		};
		#if sys
		if (result.needsVoices && FileSystem.exists(Paths.modFolders('songs/' + audioKey(song, 'Voices') + '.' + Paths.SOUND_EXT)) == false
			&& !FileSystem.exists('assets/songs/' + audioKey(song, 'Voices') + '.' + Paths.SOUND_EXT))
			result.needsVoices = false;
		#end
		return result;
	}

	// Codename chart made from a Psych song (used by the chart editor's "Save CNE").
	public static function fromPsych(song:SwagSong):Dynamic
	{
		var kc:Int = song.keyCount != null ? song.keyCount : 4;
		var dadLine:Array<Dynamic> = [], bfLine:Array<Dynamic> = [], gfLine:Array<Dynamic> = [];
		var noteTypes:Array<String> = [];
		var events:Array<Dynamic> = [];

		var time:Float = 0;
		var bpm:Float = song.bpm;
		var lastTarget:Int = -1;
		for (sec in song.notes)
		{
			if (sec.changeBPM && sec.bpm > 0 && sec.bpm != bpm)
			{
				bpm = sec.bpm;
				events.push({time: time, name: 'BPM Change', params: [bpm]});
			}
			var target:Int = sec.gfSection ? 2 : (sec.mustHitSection ? 1 : 0);
			if (target != lastTarget)
			{
				events.push({time: time, name: 'Camera Movement', params: [target]});
				lastTarget = target;
			}

			var notes:Array<Dynamic> = sec.sectionNotes;
			for (n in notes)
			{
				var data:Int = Std.int(n[1]);
				if (data < 0) continue;
				var player:Bool = sec.mustHitSection ? data < kc : data >= kc;
				var typeName:String = n[3] != null && (n[3] is String) ? n[3] : '';
				var gfNote:Bool = typeName == 'GF Sing' || (sec.gfSection && !player);
				if (typeName == 'GF Sing') typeName = '';
				var type:Int = 0;
				if (typeName != '')
				{
					var i:Int = noteTypes.indexOf(typeName);
					if (i < 0) { noteTypes.push(typeName); i = noteTypes.length - 1; }
					type = i + 1;
				}
				var note:Dynamic = {time: n[0], id: data % kc, type: type, sLen: n[2] != null ? n[2] : 0};
				(player ? bfLine : (gfNote ? gfLine : dadLine)).push(note);
			}
			var beats:Float = sec.sectionBeats > 0 ? sec.sectionBeats : 4;
			time += beats * (60000 / bpm);
		}

		var psychEvents:Array<Dynamic> = song.events != null ? song.events : [];
		for (group in psychEvents)
		{
			var list:Array<Dynamic> = group[1];
			for (ev in list)
			{
				var name:String = ev[0], v1:String = ev[1], v2:String = ev[2];
				var params:Array<Dynamic> = switch (name)
				{
					case 'Play Animation':
						var who:String = v2 != null ? v2.toLowerCase().trim() : '';
						[who == 'bf' || who == 'boyfriend' || who == '1' ? 1 : (who == 'gf' || who == 'girlfriend' || who == '2' ? 2 : 0), v1, true];
					default:
						eventParams(v1, v2);
				}
				events.push({time: group[0], name: name, params: params});
			}
		}
		events.sort(function(a, b) return Reflect.compare(a.time, b.time));

		for (line in [dadLine, bfLine, gfLine]) line.sort(function(a, b) return Reflect.compare(a.time, b.time));
		return {
			strumLines: [
				{characters: [song.player2], type: 0, notes: dadLine, position: 'dad', keyCount: kc},
				{characters: [song.player1], type: 1, notes: bfLine, position: 'boyfriend', keyCount: kc},
				{characters: [song.gfVersion != null ? song.gfVersion : 'gf'], type: 2, notes: gfLine, position: 'girlfriend', visible: false, keyCount: kc}
			],
			events: events,
			meta: {name: Paths.formatToSongPath(song.song), bpm: song.bpm, needsVoices: song.needsVoices},
			codenameChart: true,
			stage: song.stage,
			scrollSpeed: song.speed,
			noteTypes: noteTypes
		};
	}

	// Writes the song to `songs/<song>/charts/<difficulty>.json` in codename format
	// (inside the folder it came from, or `mods/songs/<song>/`). Returns the path.
	public static function save(song:SwagSong, difficulty:String):String
	{
		#if sys
		var key:String = Paths.formatToSongPath(song.song);
		var dir:String = songDir(key);
		if (dir == null || dir.startsWith('assets/'))
		{
			var mod:String = Paths.currentModDirectory;
			dir = (mod != null && mod.length > 0 ? 'mods/' + mod + '/' : 'mods/') + 'songs/' + key + '/';
		}
		FileSystem.createDirectory(dir + 'charts');
		var diff:String = difficulty != null && difficulty.length > 0 ? difficulty.toLowerCase() : 'normal';
		var path:String = dir + 'charts/' + diff + '.json';
		File.saveContent(path, Json.stringify(fromPsych(song), null, '\t'));
		if (!FileSystem.exists(dir + 'meta.json')) createMeta(dir, key);
		return path;
		#else
		return null;
		#end
	}

	static function convertEvent(name:String, params:Array<Dynamic>, lines:Array<Dynamic>, lineSide:Array<Int>, lineIsGf:Array<Bool>, speed:Float, bpm:Float):Array<String>
	{
		inline function str(v:Dynamic):String
			return v == null ? '' : Std.string(v);

		function charOf(line:Dynamic):String
		{
			var i:Null<Int> = Std.parseInt(str(line));
			if (i == null || i < 0 || i >= lineSide.length) return 'dad';
			return lineIsGf[i] ? 'gf' : (lineSide[i] == 1 ? 'bf' : 'dad');
		}

		return switch (name)
		{
			case 'Camera Movement' | 'BPM Change' | 'Unknown' | 'Time Signature Change':
				null; // already in the sections
			case 'Add Camera Zoom':
				params[1] == 'camHUD' ? [name, '0', str(params[0])] : [name, str(params[0]), '0'];
			case 'Play Animation':
				['Play Animation', str(params[1]), charOf(params[0])];
			case 'Scroll Speed Change':
				var mult:Float = (params[1] != null ? params[1] : speed) / (speed != 0 ? speed : 1);
				if (params[5] == true) mult = params[1];
				var secs:Float = params[0] == true && params[2] != null ? params[2] * (60 / bpm / 4) : 0;
				['Change Scroll Speed', str(mult), str(secs)];
			case 'Character Change':
				var i:Null<Int> = Std.parseInt(str(params[0]));
				var who:String = (i != null && i >= 0 && i < lineSide.length) ? (lineIsGf[i] ? 'gf' : (lineSide[i] == 1 ? 'bf' : 'dad')) : 'dad';
				['Change Character', who, str(params[2])];
			default:
				[name, Json.stringify(params), PARAMS_TAG];
		}
	}

	// Params of an event, from its psych values (`[value1, value2]` when it isn't a codename event).
	public static function eventParams(value1:String, value2:String):Array<Dynamic>
	{
		if (value2 == PARAMS_TAG)
		{
			try
			{
				var p:Dynamic = Json.parse(value1);
				if (p is Array) return p;
			}
			catch (e:Dynamic) {}
		}
		return [value1, value2];
	}
}
