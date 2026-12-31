package scripting;

import StageData.StageFile;
import flixel.FlxBasic;
import flixel.FlxSprite;
import flixel.util.FlxColor;

using StringTools;

// Codename Engine XML files:
// - `data/characters/<name>.xml` is turned into a Psych character json when `characters/<name>.json` doesn't exist.
// - `data/stages/<name>.xml` builds the stage when `stages/<name>.json` doesn't exist.
class CodenameXml
{
	// ---------- helpers ----------

	static function att(node:Xml, name:String, ?def:String):String
	{
		var v:String = node.get(name);
		return v != null ? v : def;
	}

	static function num(node:Xml, name:String, def:Float):Float
	{
		var v:String = node.get(name);
		if (v == null) return def;
		var f:Float = Std.parseFloat(v);
		return Math.isNaN(f) ? def : f;
	}

	static function bool(node:Xml, name:String, def:Bool):Bool
	{
		var v:String = node.get(name);
		return v == null ? def : v.trim().toLowerCase() == 'true';
	}

	// "2..5,0,1" -> [2, 3, 4, 5, 0, 1]
	public static function indices(text:String):Array<Int>
	{
		var list:Array<Int> = [];
		if (text == null || text.trim().length == 0) return list;
		for (part in text.split(','))
		{
			part = part.trim();
			if (part.contains('..'))
			{
				var range:Array<String> = part.split('..');
				var a:Null<Int> = Std.parseInt(range[0]), b:Null<Int> = Std.parseInt(range[1]);
				if (a == null || b == null) continue;
				if (a <= b) for (i in a...b + 1) list.push(i);
				else
				{
					var i:Int = a;
					while (i >= b) list.push(i--);
				}
			}
			else
			{
				var i:Null<Int> = Std.parseInt(part);
				if (i != null) list.push(i);
			}
		}
		return list;
	}

	static function color(text:String, def:FlxColor):FlxColor
	{
		if (text == null) return def;
		var c:Null<FlxColor> = FlxColor.fromString(text.trim());
		return c != null ? c : def;
	}

	static function root(text:String, name:String):Xml
	{
		try
		{
			var doc:Xml = Xml.parse(text);
			for (el in doc.elements()) if (el.nodeName == name) return el;
			return doc.firstElement();
		}
		catch (e:Dynamic)
		{
			ScriptLog.error('XML: $e');
			return null;
		}
	}

	// ---------- characters ----------

	// Psych character json made from a Codename character XML.
	public static function character(text:String, sidePlayer:Bool):Dynamic
	{
		var node:Xml = root(text, 'character');
		if (node == null) return null;

		var c:FlxColor = color(att(node, 'color'), 0xFFA1A1A1);
		var xmlPlayer:Bool = bool(node, 'isPlayer', false);
		var swap:Bool = xmlPlayer != sidePlayer;

		var anims:Array<Dynamic> = [];
		for (a in node.elementsNamed('anim'))
		{
			var name:String = att(a, 'name', '');
			// a character made for the other side has its left/right poses swapped, like codename does
			if (swap)
			{
				if (name.startsWith('singLEFT')) name = 'singRIGHT' + name.substr(8);
				else if (name.startsWith('singRIGHT')) name = 'singLEFT' + name.substr(9);
			}
			anims.push({
				anim: name,
				name: att(a, 'anim', ''),
				fps: Std.int(num(a, 'fps', 24)),
				loop: bool(a, 'loop', false),
				indices: indices(att(a, 'indices')),
				offsets: [Std.int(num(a, 'x', 0)), Std.int(num(a, 'y', 0))]
			});
		}

		var json:Dynamic = {
			animations: anims,
			image: 'characters/' + att(node, 'sprite', 'BOYFRIEND'),
			scale: num(node, 'scale', 1),
			sing_duration: num(node, 'holdTime', 4),
			healthicon: att(node, 'icon', 'face'),
			position: [num(node, 'x', 0), num(node, 'y', 0)],
			camera_position: [num(node, 'camx', 0), num(node, 'camy', 0)],
			flip_x: bool(node, 'flipX', false),
			no_antialiasing: !bool(node, 'antialiasing', true),
			healthbar_colors: [c.red, c.green, c.blue]
		};
		if (node.exists('gameOverChar')) json.gameOverChar = att(node, 'gameOverChar');
		return json;
	}
}

// A stage built from a Codename Engine XML (`data/stages/<name>.xml`).
class XmlStage
{
	public var name:String;
	public var data:StageFile;
	// Sprites by their `name` attribute.
	public var sprites:Map<String, FlxSprite> = [];
	// What goes before the characters (`back`) and right after each one (`girlfriend`, `dad`, `boyfriend`).
	public var layers:Map<String, Array<FlxBasic>> = ['back' => [], 'girlfriend' => [], 'dad' => [], 'boyfriend' => []];

	var folder:String = '';
	var beatSprites:Array<{spr:FlxSprite, anim:String, interval:Int}> = [];

	public static function load(stage:String):XmlStage
	{
		var path:String = ScriptPaths.file('data/stages/' + stage + '.xml');
		if (path == null) return null;
		var text:String = ScriptPaths.getText(path);
		if (text == null) return null;
		try
		{
			return new XmlStage(stage, Xml.parse(text));
		}
		catch (e:Dynamic)
		{
			ScriptLog.error('$path: $e');
			return null;
		}
	}

	public function new(name:String, doc:Xml)
	{
		this.name = name;
		var node:Xml = null;
		for (el in doc.elements()) if (el.nodeName == 'stage') node = el;
		if (node == null) node = doc.firstElement();

		folder = node.get('folder') != null ? node.get('folder') : '';
		if (folder.length > 0 && !folder.endsWith('/')) folder += '/';

		var zoom:Float = Std.parseFloat(node.get('zoom'));
		data = {
			directory: '',
			defaultZoom: Math.isNaN(zoom) ? 1.05 : zoom,
			isPixelStage: node.get('pixel') == 'true' || name.startsWith('school'),
			boyfriend: [770, 100],
			girlfriend: [400, 130],
			opponent: [100, 100],
			hide_girlfriend: true,
			camera_boyfriend: [0, 0],
			camera_opponent: [0, 0],
			camera_girlfriend: [0, 0],
			camera_speed: 1
		};
		var layer:String = 'back';
		parse(node, layer);
	}

	function parse(node:Xml, startLayer:String):String
	{
		var layer:String = startLayer;
		for (el in node.elements())
		{
			switch (el.nodeName)
			{
				case 'high-memory':
					if (!ClientPrefs.lowQuality) layer = parse(el, layer);
				case 'low-memory':
					if (ClientPrefs.lowQuality) layer = parse(el, layer);
				case 'boyfriend' | 'bf' | 'player':
					charNode(el, data.boyfriend, data.camera_boyfriend);
					layer = 'boyfriend';
				case 'dad' | 'opponent':
					charNode(el, data.opponent, data.camera_opponent);
					layer = 'dad';
				case 'girlfriend' | 'gf':
					charNode(el, data.girlfriend, data.camera_girlfriend);
					data.hide_girlfriend = false;
					layer = 'girlfriend';
				case 'sprite' | 'spr' | 'sparrow':
					add(layer, el.get('name'), sprite(el));
				case 'solid' | 'box':
					var spr:FlxSprite = new FlxSprite(num(el, 'x', 0), num(el, 'y', 0));
					var c:Null<FlxColor> = el.get('color') != null ? FlxColor.fromString(el.get('color')) : null;
					spr.makeGraphic(Std.int(num(el, 'width', 100)), Std.int(num(el, 'height', 100)), c != null ? c : FlxColor.BLACK);
					common(spr, el);
					add(layer, el.get('name'), spr);
			}
		}
		return layer;
	}

	function add(layer:String, name:String, spr:FlxSprite)
	{
		if (spr == null) return;
		layers.get(layer).push(spr);
		if (name != null) sprites.set(name, spr);
	}

	static function num(node:Xml, name:String, def:Float):Float
	{
		var v:String = node.get(name);
		if (v == null) return def;
		var f:Float = Std.parseFloat(v);
		return Math.isNaN(f) ? def : f;
	}

	function charNode(el:Xml, pos:Array<Dynamic>, cam:Array<Float>)
	{
		if (el.exists('x')) pos[0] = num(el, 'x', pos[0]);
		if (el.exists('y')) pos[1] = num(el, 'y', pos[1]);
		cam[0] = num(el, 'camxoffset', 0);
		cam[1] = num(el, 'camyoffset', 0);
	}

	function sprite(el:Xml):FlxSprite
	{
		var spr:FlxSprite = new FlxSprite(num(el, 'x', 0), num(el, 'y', 0));
		var key:String = folder + (el.get('sprite') != null ? el.get('sprite') : el.get('name'));
		var anims:Array<Xml> = [for (a in el.elementsNamed('anim')) a];
		if (anims.length > 0)
		{
			spr.frames = Paths.getSparrowAtlas(key);
			for (a in anims)
			{
				var name:String = a.get('name');
				var prefix:String = a.get('anim') != null ? a.get('anim') : name;
				var fps:Int = Std.int(num(a, 'fps', 24));
				var loop:Bool = a.get('loop') == 'true';
				var ind:Array<Int> = CodenameXml.indices(a.get('indices'));
				if (ind.length > 0) spr.animation.addByIndices(name, prefix, ind, '', fps, loop);
				else spr.animation.addByPrefix(name, prefix, fps, loop);
			}
			var first:String = anims[0].get('name');
			var type:String = el.get('type') != null ? el.get('type').toLowerCase() : 'loop';
			spr.animation.play(first, true);
			if (type == 'beat' || type == 'onbeat')
				beatSprites.push({spr: spr, anim: first, interval: Std.int(Math.max(1, num(el, 'beatInterval', 1)))});
		}
		else
		{
			var graphic = Paths.image(key);
			if (graphic != null) spr.loadGraphic(graphic);
		}
		common(spr, el);
		return spr;
	}

	function common(spr:FlxSprite, el:Xml)
	{
		var scroll:Float = num(el, 'scroll', 1);
		spr.scrollFactor.set(num(el, 'scrollx', scroll), num(el, 'scrolly', scroll));
		var scale:Float = num(el, 'scale', 1);
		spr.scale.set(num(el, 'scalex', scale), num(el, 'scaley', scale));
		if (el.get('updateHitbox') != 'false') spr.updateHitbox();
		spr.alpha = num(el, 'alpha', 1);
		spr.angle = num(el, 'angle', 0);
		spr.flipX = el.get('flipX') == 'true';
		spr.flipY = el.get('flipY') == 'true';
		spr.antialiasing = el.get('antialiasing') != 'false' && ClientPrefs.globalAntialiasing && !data.isPixelStage;
		if (el.get('color') != null && el.nodeName != 'solid' && el.nodeName != 'box')
		{
			var c:Null<FlxColor> = FlxColor.fromString(el.get('color'));
			if (c != null) spr.color = c;
		}
	}

	// Same as codename's `stage.getSprite(name)`.
	public function getSprite(name:String):FlxSprite
		return sprites.get(name);

	public function beatHit(beat:Int)
	{
		for (b in beatSprites)
			if (beat % b.interval == 0) b.spr.animation.play(b.anim, true);
	}
}
