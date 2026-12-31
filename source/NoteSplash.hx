package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;

class NoteSplash extends FlxSprite
{
	// 6K: each lane gets the color of its own note, Shaggy-mod colors (L1 purple, Up green, R1 red, L2 yellow, Down violet, R2 dark blue).
	// The splash atlas only has purple/blue/green/red, so the other colors are hue-shifted from the closest one.
	static var SPLASH_ANIM_6K:Array<Int> = [0, 2, 3, 3, 0, 1]; // 0 purple, 1 blue, 2 green, 3 red
	static var SPLASH_HUE_6K:Array<Float> = [21 / 360, 0, 0, 51 / 360, -39 / 360, 48 / 360]; // splash hues: purple 300, blue 180, green 120, red 0

	public var colorSwap:ColorSwap = null;
	private var idleAnim:String;
	private var textureLoaded:String = null;

	public function new(x:Float = 0, y:Float = 0, ?note:Int = 0) {
		super(x, y);

		var skin:String = 'noteSplashes';
		if(PlayState.SONG.splashSkin != null && PlayState.SONG.splashSkin.length > 0) skin = PlayState.SONG.splashSkin;

		loadAnims(skin);
		
		colorSwap = new ColorSwap();
		shader = colorSwap.shader;

		setupNoteSplash(x, y, note);
		antialiasing = ClientPrefs.globalAntialiasing;
	}

	public function setupNoteSplash(x:Float, y:Float, note:Int = 0, texture:String = null, hueColor:Float = 0, satColor:Float = 0, brtColor:Float = 0) {
		// splash art is made for 4K-sized notes; scale it (around its center) for 6K
		var baseWidth:Float = 160 * Mania.SCALE_4K;
		var sizeDiff:Float = (Note.swagWidth - baseWidth) / 2;
		setPosition(x - baseWidth * 0.95 + sizeDiff, y - baseWidth + sizeDiff);
		scale.set(Note.swagWidth / baseWidth, Note.swagWidth / baseWidth);
		alpha = 0.6;
		var hueShift:Float = 0;
		if (Mania.is6K && note >= 0 && note < SPLASH_ANIM_6K.length)
		{
			hueShift = SPLASH_HUE_6K[note];
			note = SPLASH_ANIM_6K[note];
		}
		else
			note = Mania.dir(note);

		if(texture == null) {
			texture = 'noteSplashes';
			if(PlayState.SONG.splashSkin != null && PlayState.SONG.splashSkin.length > 0) texture = PlayState.SONG.splashSkin;
		}

		if(textureLoaded != texture) {
			loadAnims(texture);
		}
		colorSwap.hue = hueColor + hueShift;
		colorSwap.saturation = satColor;
		colorSwap.brightness = brtColor;
		offset.set(10, 10);

		var animNum:Int = FlxG.random.int(1, 2);
		animation.play('note' + note + '-' + animNum, true);
		if(animation.curAnim != null)animation.curAnim.frameRate = 24 + FlxG.random.int(-2, 2);
	}

	function loadAnims(skin:String) {
		frames = Paths.getSparrowAtlas(skin);
		for (i in 1...3) {
			animation.addByPrefix("note1-" + i, "note splash blue " + i, 24, false);
			animation.addByPrefix("note2-" + i, "note splash green " + i, 24, false);
			animation.addByPrefix("note0-" + i, "note splash purple " + i, 24, false);
			animation.addByPrefix("note3-" + i, "note splash red " + i, 24, false);
		}
	}

	override function update(elapsed:Float) {
		if(animation.curAnim != null)if(animation.curAnim.finished) kill();

		super.update(elapsed);
	}
}