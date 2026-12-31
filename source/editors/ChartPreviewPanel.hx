package editors;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.graphics.FlxGraphic;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.group.FlxGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import haxe.Json;
import openfl.display.BitmapData;
import openfl.geom.Matrix;
import openfl.geom.Point;
import openfl.geom.Rectangle;
import openfl.utils.AssetType;
import Character.CharacterFile;

using StringTools;

// Chart editor: pictures of the song's opponent, boyfriend, girlfriend, stage and note texture.
// Hovering an item of an open dropdown list shows that item before picking it.
class ChartPreviewPanel extends FlxGroup
{
	public static inline var X:Float = 975;
	public static inline var Y:Float = 225; // under the Beat Snap line
	static inline var W:Int = 140;
	static inline var H:Int = 145;
	static inline var GAP:Int = 10;
	static inline var STAGE_H:Int = 160;

	public var opponent:PreviewBox;
	public var boyfriend:PreviewBox;
	public var girlfriend:PreviewBox;
	public var notes:PreviewBox;
	public var stage:PreviewBox;

	public function new()
	{
		super();
		add(opponent = new PreviewBox(X, Y, W, H, 'Opponent'));
		add(boyfriend = new PreviewBox(X + W + GAP, Y, W, H, 'Boyfriend'));
		add(girlfriend = new PreviewBox(X, Y + H + GAP, W, H, 'Girlfriend'));
		add(notes = new PreviewBox(X + W + GAP, Y + H + GAP, W, H, 'Note Texture'));
		add(stage = new PreviewBox(X, Y + (H + GAP) * 2, W * 2 + GAP, STAGE_H, 'Stage'));
	}

	// Each box loads its picture only when the name changes (hovered names wait a moment, so scrolling a list stays fast).
	public function show(opp:String, bf:String, gf:String, noteSkin:String, stageName:String, hoveredBox:PreviewBox, elapsed:Float)
	{
		opponent.want(opp, hoveredBox == opponent, elapsed, loadCharacter);
		boyfriend.want(bf, hoveredBox == boyfriend, elapsed, loadCharacter);
		girlfriend.want(gf, hoveredBox == girlfriend, elapsed, loadCharacter);
		notes.want((noteSkin == null || noteSkin.length == 0) ? 'NOTE_assets' : noteSkin, false, elapsed, loadNotes); // empty = default notes
		stage.want(stageName, hoveredBox == stage, elapsed, loadStage);
	}

	// ---------- characters: their idle animation ----------

	static function loadCharacter(box:PreviewBox, name:String):Bool
	{
		var json:CharacterFile = null;
		try
		{
			if (!Paths.fileExists('characters/$name.json', TEXT)) return false;
			json = cast Json.parse(Paths.getTextFromFile('characters/$name.json'));
		}
		catch (e:Dynamic) return false;
		if (json == null || json.image == null) return false;

		var frames:FlxAtlasFrames = null;
		if (Paths.fileExists('images/' + json.image + '.xml', TEXT)) frames = Paths.getSparrowAtlas(json.image);
		else if (Paths.fileExists('images/' + json.image + '.txt', TEXT)) frames = Paths.getPackerAtlas(json.image);
		if (frames == null) return false; // Animate atlas characters have no single sheet to show

		var spr:FlxSprite = box.sprite;
		spr.frames = frames;
		var anim = null;
		for (a in json.animations)
			if (a.anim == 'idle' || a.anim == 'danceLeft') { anim = a; break; }
		if (anim == null && json.animations.length > 0) anim = json.animations[0];
		if (anim == null) return false;

		if (anim.indices != null && anim.indices.length > 0)
			spr.animation.addByIndices('preview', anim.name, anim.indices, '', anim.fps, true);
		else
			spr.animation.addByPrefix('preview', anim.name, anim.fps, true);
		if (spr.animation.getByName('preview') == null || spr.animation.getByName('preview').numFrames == 0) return false;
		spr.animation.play('preview', true);
		spr.flipX = json.flip_x == true;
		spr.antialiasing = !json.no_antialiasing && ClientPrefs.globalAntialiasing;
		box.fit();
		return true;
	}

	// ---------- note texture: the four arrows ----------

	static var NOTE_FRAMES:Array<String> = ['purple0', 'blue0', 'green0', 'red0'];

	static function loadNotes(box:PreviewBox, skin:String):Bool
	{
		var key:String = (skin == null || skin.length == 0) ? 'NOTE_assets' : skin;
		if (!Paths.fileExists('images/$key.xml', TEXT)) return false;
		var frames:FlxAtlasFrames = Paths.getSparrowAtlas(key);
		if (frames == null) return false;

		var size:Int = 32;
		var canvas:BitmapData = new BitmapData(size * 4 + 12, size, true, 0);
		var i:Int = 0;
		for (prefix in NOTE_FRAMES)
		{
			var frame = null;
			for (f in frames.frames)
				if (f.name != null && f.name.startsWith(prefix)) { frame = f; break; }
			if (frame != null)
			{
				var piece:BitmapData = frame.paint();
				var s:Float = size / Math.max(piece.width, piece.height);
				var m:Matrix = new Matrix();
				m.scale(s, s);
				m.translate(i * (size + 4), 0);
				canvas.draw(piece, m, null, null, null, true);
				piece.dispose();
			}
			i++;
		}
		box.sprite.loadGraphic(canvas);
		box.sprite.antialiasing = ClientPrefs.globalAntialiasing;
		box.fit();
		return true;
	}

	// ---------- stage: the images its Lua loads, at their positions ----------

	static var stageCache:Map<String, BitmapData> = [];

	static var MAKE_SPRITE:EReg = ~/make(Animated)?LuaSprite\(\s*['"]([^'"]+)['"]\s*,\s*['"]([^'"]*)['"]\s*(?:,\s*(-?[\d.]+)\s*)?(?:,\s*(-?[\d.]+)\s*)?/;
	static var SCALE:EReg = ~/scaleObject\(\s*['"]([^'"]+)['"]\s*,\s*(-?[\d.]+)\s*(?:,\s*(-?[\d.]+)\s*)?/;
	static var CAMERA:EReg = ~/setObjectCamera\(\s*['"]([^'"]+)['"]\s*,\s*['"]([^'"]+)['"]/;

	static function loadStage(box:PreviewBox, name:String):Bool
	{
		var bitmap:BitmapData = stageCache.get(name);
		if (bitmap == null)
		{
			bitmap = buildStage(name, box.boxWidth - 8, box.boxHeight - 30);
			if (bitmap == null) return false;
			stageCache.set(name, bitmap);
		}
		box.sprite.loadGraphic(bitmap);
		box.sprite.antialiasing = ClientPrefs.globalAntialiasing;
		box.fit();
		return true;
	}

	static function buildStage(name:String, maxW:Int, maxH:Int):BitmapData
	{
		var parts:Array<{key:String, image:String, animated:Bool, x:Float, y:Float, sx:Float, sy:Float}> = [];

		if (name == 'stage') // Psych's built-in week 1 stage
		{
			parts.push({key: 'bg', image: 'stageback', animated: false, x: -600, y: -200, sx: 1, sy: 1});
			parts.push({key: 'front', image: 'stagefront', animated: false, x: -650, y: 600, sx: 1.1, sy: 1.1});
		}
		else
		{
			if (!Paths.fileExists('stages/$name.lua', TEXT)) return null;
			var lua:String = Paths.getTextFromFile('stages/$name.lua');
			if (lua == null) return null;

			var hidden:Map<String, Bool> = [];
			var text:String = lua;
			while (CAMERA.match(text))
			{
				var cam:String = CAMERA.matched(2).toLowerCase();
				if (cam != 'game' && cam != 'camgame') hidden.set(CAMERA.matched(1), true);
				text = CAMERA.matchedRight();
			}

			var scales:Map<String, Array<Float>> = [];
			text = lua;
			while (SCALE.match(text))
			{
				var sx:Float = Std.parseFloat(SCALE.matched(2));
				var sy:Float = SCALE.matched(3) != null ? Std.parseFloat(SCALE.matched(3)) : sx;
				scales.set(SCALE.matched(1), [sx, sy]);
				text = SCALE.matchedRight();
			}

			text = lua;
			while (MAKE_SPRITE.match(text))
			{
				var key:String = MAKE_SPRITE.matched(2);
				var image:String = MAKE_SPRITE.matched(3);
				if (image.length > 0 && !hidden.exists(key))
				{
					var s:Array<Float> = scales.exists(key) ? scales.get(key) : [1, 1];
					parts.push({
						key: key,
						image: image,
						animated: MAKE_SPRITE.matched(1) != null,
						x: MAKE_SPRITE.matched(4) != null ? Std.parseFloat(MAKE_SPRITE.matched(4)) : 0,
						y: MAKE_SPRITE.matched(5) != null ? Std.parseFloat(MAKE_SPRITE.matched(5)) : 0,
						sx: s[0],
						sy: s[1]
					});
				}
				text = MAKE_SPRITE.matchedRight();
			}
		}

		// load each picture (first frame for animated ones)
		var pieces:Array<{bmp:BitmapData, x:Float, y:Float, sx:Float, sy:Float}> = [];
		for (p in parts)
		{
			var bmp:BitmapData = null;
			try
			{
				if (p.animated && Paths.fileExists('images/' + p.image + '.xml', TEXT))
				{
					var frames:FlxAtlasFrames = Paths.getSparrowAtlas(p.image);
					if (frames != null && frames.frames.length > 0) bmp = frames.frames[0].paint();
				}
				else if (Paths.fileExists('images/' + p.image + '.png', IMAGE))
				{
					var g:FlxGraphic = Paths.image(p.image);
					if (g != null) bmp = g.bitmap;
				}
			}
			catch (e:Dynamic) bmp = null;
			if (bmp != null && bmp.width > 1 && bmp.height > 1)
				pieces.push({bmp: bmp, x: p.x, y: p.y, sx: Math.abs(p.sx), sy: Math.abs(p.sy)});
		}
		if (pieces.length == 0) return null;

		var minX:Float = Math.POSITIVE_INFINITY, minY:Float = Math.POSITIVE_INFINITY;
		var maxX:Float = Math.NEGATIVE_INFINITY, maxY:Float = Math.NEGATIVE_INFINITY;
		for (p in pieces)
		{
			// scaleObject scales around the sprite's top-left after updateHitbox, like the game
			minX = Math.min(minX, p.x);
			minY = Math.min(minY, p.y);
			maxX = Math.max(maxX, p.x + p.bmp.width * p.sx);
			maxY = Math.max(maxY, p.y + p.bmp.height * p.sy);
		}
		var scale:Float = Math.min(maxW / (maxX - minX), maxH / (maxY - minY));
		var canvas:BitmapData = new BitmapData(Std.int(Math.max(1, (maxX - minX) * scale)), Std.int(Math.max(1, (maxY - minY) * scale)), true, 0xFF000000);
		for (p in pieces)
		{
			var m:Matrix = new Matrix();
			m.scale(p.sx * scale, p.sy * scale);
			m.translate((p.x - minX) * scale, (p.y - minY) * scale);
			canvas.draw(p.bmp, m, null, null, null, true);
		}
		return canvas;
	}
}

class PreviewBox extends FlxGroup
{
	public var boxWidth:Int;
	public var boxHeight:Int;
	public var sprite:FlxSprite;

	var x:Float;
	var y:Float;
	var bg:FlxSprite;
	var nameText:FlxText;
	var shown:String = null;
	var waiting:String = null;
	var waitTime:Float = 0;

	public function new(x:Float, y:Float, w:Int, h:Int, title:String)
	{
		super();
		this.x = x;
		this.y = y;
		boxWidth = w;
		boxHeight = h;

		bg = new FlxSprite(x, y).makeGraphic(w, h, 0xC0000000);
		bg.scrollFactor.set();
		add(bg);

		var titleText:FlxText = new FlxText(x + 4, y + 2, w - 8, title, 10);
		titleText.scrollFactor.set();
		titleText.color = 0xFFAAAAAA;
		add(titleText);

		sprite = new FlxSprite();
		sprite.scrollFactor.set();
		sprite.visible = false;
		add(sprite);

		nameText = new FlxText(x + 4, y + h - 15, w - 8, '', 10);
		nameText.scrollFactor.set();
		nameText.alignment = CENTER;
		add(nameText);
	}

	// Shows `name`; while hovering a list it waits a moment, so passing over items doesn't load them all.
	public function want(name:String, hovered:Bool, elapsed:Float, loader:PreviewBox->String->Bool)
	{
		if (name == null) name = '';
		if (name == shown) { waiting = null; return; }
		if (hovered)
		{
			if (waiting != name) { waiting = name; waitTime = 0; }
			waitTime += elapsed;
			if (waitTime < 0.15) return;
		}
		shown = name;
		waiting = null;

		sprite.animation.destroyAnimations();
		var ok:Bool = false;
		try
		{
			ok = name.length > 0 && loader(this, name);
		}
		catch (e:Dynamic)
		{
			trace('Chart preview: could not load $name: $e');
			ok = false;
		}
		sprite.visible = ok;
		nameText.text = name.length == 0 ? '(none)' : (ok ? name : name + '\n(no preview)');
		nameText.y = y + boxHeight - (ok ? 15 : 28);
		nameText.color = hovered ? FlxColor.YELLOW : FlxColor.WHITE;
	}

	// Fits the picture inside the box, under the title and above the name.
	public function fit()
	{
		var fw:Float = Math.max(1, sprite.frameWidth);
		var fh:Float = Math.max(1, sprite.frameHeight);
		var s:Float = Math.min((boxWidth - 8) / fw, (boxHeight - 32) / fh);
		sprite.scale.set(s, s);
		sprite.updateHitbox();
		sprite.setPosition(x + (boxWidth - sprite.width) / 2, y + 15 + (boxHeight - 32 - sprite.height) / 2);
	}
}
