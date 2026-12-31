package;

#if desktop
import Discord.DiscordClient;
#end
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.effects.FlxFlicker;
import flixel.math.FlxMath;
import flixel.system.FlxSound;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import openfl.display.BitmapData;
#if sys
import sys.FileSystem;
#end

using StringTools;

typedef FreeplaySong = {
	var name:String; // display name = picture file name (menus/freeplay/freeplay/pictures/<name>.png)
	var difficulties:Array<String>; // chart files: data/<song>/<song>-<difficulty>.json
	@:optional var secret:Bool; // only listed after its code was typed in the sound test (or in the main menu)
	@:optional var unlockWhenBeaten:Bool; // secret song listed only after it was finished once (Ultra-Instinct, code EXEV1)
	@:optional var difficultyInfo:Array<String>; // small text under each difficulty in the prompt
	@:optional var mod:String; // mod folder of a song found in songs/<song>/charts/ (codename layout)
}

typedef Ember = {
	var spr:FlxSprite;
	var baseX:Float;
	var speed:Float;
	var sway:Float;
	var phase:Float;
	var baseAlpha:Float;
}

// Sonic.exe Reborn freeplay:
//  - black jagged bar on the left: song list (alphabet), accuracy in the middle, score at the bottom
//  - framed song art on the right ("monitor" static + glitch on change), scrolling up/down
//  - songs never played show "???" and the quest art (unless DEV_BUILD)
//  - Midnight Fright asks for the difficulty: Canon (6K) or Mania (4K)
class FreeplayState extends MusicBeatState
{
	public static var SONGS:Array<FreeplaySong> = [
		{name: 'Too Slow', difficulties: ['Hard']}, // the only one listed without a code
		{name: 'Cycles', difficulties: ['Hard'], secret: true},
		{name: 'Endless', difficulties: ['Hard'], secret: true},
		{name: 'Endeavours', difficulties: ['Hard'], secret: true},
		{name: 'Sunshine', difficulties: ['Hard'], secret: true},
		{name: 'Milk', difficulties: ['Hard'], secret: true},
		{name: 'FunkCraft', difficulties: ['Hard'], secret: true},
		{name: 'Soulless', difficulties: ['Hard'], secret: true},
		{name: '0n3-l1f3', difficulties: ['Hard'], secret: true},
		{name: 'Blind Love', difficulties: ['Hard'], secret: true},
		{name: 'Grimber', difficulties: ['Hard'], secret: true},
		{name: 'Sleepless', difficulties: ['Hard'], secret: true},
		{name: 'Speed Impotent', difficulties: ['Hard'], secret: true},
		{name: 'Stardust Speeding', difficulties: ['Hard'], secret: true},
		{name: 'Trypophobia', difficulties: ['Hard'], secret: true},
		{name: 'Midnight Fright', difficulties: ['Canon', 'Mania'], difficultyInfo: ['6K', '4K'], secret: true},
		{name: 'Bloody Xmas', difficulties: ['Hard'], secret: true},
		{name: 'Ultra-Instinct', difficulties: ['Hard'], secret: true, unlockWhenBeaten: true} // EXEV1 during Too Slow plays it; listed only after it is won
	];

	// Freeplay music: put it in assets/preload/music/<FREEPLAY_MUSIC>.ogg (until then the menu music keeps playing)
	static inline var FREEPLAY_MUSIC:String = 'exeFreeplay';
	static inline var FREEPLAY_BPM:Float = 122; // the beat bumps follow it

	static inline var PATH:String = 'menus/freeplay/freeplay/';
	static inline var ART_SCALE:Float = 1280 / 1286;

	// Layout (screen pixels, measured on the reference)
	static inline var FRAME_X:Float = 921; // center of the selected frame
	static inline var FRAME_Y:Float = 365;
	static inline var FRAME_SCALE:Float = 0.69;
	static inline var FRAME_SPACING:Float = 515;
	static inline var ARROW_UP_Y:Float = 140;
	static inline var ARROW_DOWN_Y:Float = 589;
	static inline var ARROW_SCALE:Float = 0.9;
	static inline var BAR_X:Float = -15; // teeth tips end at x ~579
	static inline var NAME_X:Float = 28;
	static inline var NAME_CY:Float = 245; // vertical centre of the selected song's name
	static inline var NAME_SPACING:Float = 135; // distance to the names above/below
	static inline var NAME_MAX_W:Float = 470; // long names shrink to stay on the black bar
	static inline var NAME_SIDE_SCALE:Float = 0.6; // size of the neighbour names
	static inline var NAME_SIZE:Int = 84;
	static inline var NAME_FONT:String = 'Bellerose.ttf';
	static inline var STATS_FONT:String = 'Rocodecoco-Plain.otf';
	static inline var STATS_X:Float = 30;
	static inline var STATS_W:Float = 430;
	static inline var DIVIDER_Y:Float = 440;
	static inline var ACC_Y:Float = 456; // accuracy: middle of the bar
	static inline var SCORE_Y:Float = 584; // score: bottom of the bar

	static inline var THEME_RED:FlxColor = 0xFFC4001F;
	static inline var INTRO_DELAY:Float = 0.3; // let the transition reveal the screen first

	public static var vocals:FlxSound = null;
	static var curSelected:Int = 0;

	var songs:Array<FreeplaySong> = [];
	var pictures:Array<FlxSprite> = [];
	var frames:Array<FlxSprite> = [];
	var targetScroll:Int = 0;
	var scroll:Float = 0;

	var names:Array<FlxText> = [];
	var nameFit:Array<Float> = [];
	var arrowUp:FlxSprite;
	var arrowDown:FlxSprite;
	var bar:FlxSprite;
	var barShadow:FlxSprite;
	var embers:Array<Ember> = [];
	var tvStatic:FlxSprite;
	var tvFlash:FlxSprite;

	// stats
	var divider:FlxSprite;
	var accLabel:FlxText;
	var accText:FlxText;
	var accBarBG:FlxSprite;
	var accBar:FlxSprite;
	var scoreLabel:FlxText;
	var scoreText:FlxText;
	var hint:FlxText;
	var lerpScore:Float = 0;
	var intendedScore:Int = 0;
	var lerpRating:Float = 0;
	var intendedRating:Float = 0;

	// animation state
	var time:Float = 0;
	var introX:Float = 1; // bar
	var introFrames:Float = 1;
	var introNames:Float = 1.5;
	var introStats:Float = 1;
	var introArrows:Float = 0;
	var outro:Float = 0;
	var acceptZoom:Float = 0; // zoom into the chosen art (the transition starts halfway)
	var punch:Float = 0; // selected frame kick on change (elastic)
	var punchDir:Int = 1;
	var glitch:Float = 0; // static burst on the selected picture
	var flash:Float = 0; // white flash on the selected picture
	var nameKick:Float = 0;
	var kickUp:Float = 0;
	var kickDown:Float = 0;
	var beatBump:Float = 0;
	var lastBeat:Int = -9999;

	var selected:Bool = false;
	var changedMusic:Bool = false;

	// difficulty prompt (Midnight Fright)
	var diffPrompt:Bool = false;
	var diffSelected:Int = 0;
	var diffBox:FlxSprite;
	var diffTitle:FlxText;
	var diffTexts:Array<FlxSprite> = []; // difficulty images (menudifficulties/<difficulty>.png)
	var diffInfos:Array<FlxSprite> = [];
	var diffArrowL:FlxText;
	var diffArrowR:FlxText;

	override function create()
	{
		Paths.clearStoredMemory();
		Paths.clearUnusedMemory();

		persistentUpdate = true;
		PlayState.isStoryMode = false;
		PlayState.bootedFromSoundTest = false;

		#if desktop
		DiscordClient.changePresence("In the Menus", null);
		#end

		for (song in SONGS)
			if (song.secret != true || (song.unlockWhenBeaten == true ? isBeaten(song.name) : isUnlocked(song.name)))
				songs.push(song);

		// songs dropped in mods/songs/<song>/ with a charts folder (codename layout) show up at the end
		var known:Array<String> = [for (s in SONGS) Paths.formatToSongPath(s.name)];
		for (found in scripting.CodenameChart.discover())
		{
			if (known.contains(Paths.formatToSongPath(found.name))) continue;
			known.push(Paths.formatToSongPath(found.name));
			songs.push({name: found.name, difficulties: found.difficulties, mod: found.mod});
		}
		if (curSelected >= songs.length) curSelected = 0;
		targetScroll = curSelected;
		scroll = curSelected;

		if (Paths.fileExists('music/' + FREEPLAY_MUSIC + '.' + Paths.SOUND_EXT, MUSIC))
		{
			FlxG.sound.playMusic(Paths.music(FREEPLAY_MUSIC), 0.7);
			changedMusic = true;
		}

		var bg:FlxSprite = new FlxSprite().loadGraphic(Paths.image(PATH + 'bg'));
		fit(bg);
		add(bg);

		// blood embers rising behind the frames
		for (i in 0...34)
		{
			var spr:FlxSprite = new FlxSprite().loadGraphic(Paths.image(PATH + 'hit'));
			spr.antialiasing = ClientPrefs.globalAntialiasing;
			add(spr);
			var e:Ember = {spr: spr, baseX: 0, speed: 0, sway: 0, phase: 0, baseAlpha: 0};
			resetEmber(e, true);
			embers.push(e);
		}

		for (song in songs)
		{
			var pic:FlxSprite = new FlxSprite().loadGraphic(Paths.image(PATH + 'pictures/' + artFor(song)));
			pic.antialiasing = ClientPrefs.globalAntialiasing;
			pic.scale.set(FRAME_SCALE, FRAME_SCALE);
			pic.updateHitbox();
			add(pic);
			pictures.push(pic);

			// yellow frame, purple once the song was full combo'd
			var frame:FlxSprite = new FlxSprite().loadGraphic(Paths.image(PATH + 'textures/' + (isFullCombo(song.name) ? 'purple-tex' : 'yellow-tex')));
			frame.antialiasing = ClientPrefs.globalAntialiasing;
			frame.scale.set(FRAME_SCALE, FRAME_SCALE);
			frame.updateHitbox();
			add(frame);
			frames.push(frame);
		}

		// "monitor" static + flash over the selected picture
		tvStatic = new FlxSprite().loadGraphic(makeStatic(), true, 160, 120);
		tvStatic.animation.add('static', [0, 1, 2, 3], 24, true);
		tvStatic.animation.play('static');
		tvStatic.antialiasing = false;
		add(tvStatic);

		tvFlash = new FlxSprite().makeGraphic(160, 120, FlxColor.WHITE);
		tvFlash.alpha = 0;
		add(tvFlash);

		arrowUp = makeArrow('arrowUp', ARROW_UP_Y);
		arrowDown = makeArrow('arrowDown', ARROW_DOWN_Y);

		var vignette:FlxSprite = new FlxSprite().loadGraphic(makeVignette());
		vignette.antialiasing = true;
		vignette.setGraphicSize(FlxG.width, FlxG.height);
		vignette.updateHitbox();
		add(vignette);

		// red glow behind the teeth of the bar, pulsing on the beat
		barShadow = new FlxSprite(BAR_X, 0).loadGraphic(Paths.image(PATH + 'backBG'));
		fit(barShadow);
		barShadow.color = THEME_RED;
		add(barShadow);

		bar = new FlxSprite(BAR_X, 0);
		bar.frames = Paths.getSparrowAtlas(PATH + 'backBar');
		bar.animation.addByPrefix('idle', 'backBar idle', 12, true);
		bar.animation.play('idle');
		fit(bar);
		add(bar);

		// song names: selected one big, the neighbours smaller and dimmer
		for (song in songs)
		{
			var name:FlxText = new FlxText(0, 0, 0, isRevealed(song.name) ? song.name : '???', NAME_SIZE);
			name.setFormat(Paths.font(NAME_FONT), NAME_SIZE, FlxColor.WHITE, LEFT);
			name.antialiasing = ClientPrefs.globalAntialiasing;
			name.origin.set(0, name.frameHeight / 2); // scales from the left edge, centred vertically
			nameFit.push(Math.min(1, NAME_MAX_W / Math.max(1, name.frameWidth)));
			add(name);
			names.push(name);
		}

		createStats();
		createDiffPrompt();
		changeSelection(0, false);
		lerpScore = intendedScore;
		lerpRating = intendedRating;

		// entrance: bar slides in, frames snap in from the right, names cascade, stats rise, arrows pop
		var d:Float = INTRO_DELAY;
		FlxTween.num(1, 0, 0.55, {ease: FlxEase.expoOut, startDelay: d}, function(v:Float) introX = v);
		FlxTween.num(1, 0, 0.75, {ease: FlxEase.backOut, startDelay: d + 0.05}, function(v:Float) introFrames = v);
		FlxTween.num(1.5, 0, 0.9, {startDelay: d + 0.08}, function(v:Float) introNames = v);
		FlxTween.num(1, 0, 0.6, {ease: FlxEase.expoOut, startDelay: d + 0.25}, function(v:Float) introStats = v);
		FlxTween.num(0, 1, 0.45, {ease: FlxEase.backOut, startDelay: d + 0.4}, function(v:Float) introArrows = v);
		updateFrames(0);

		super.create();
	}

	function fit(spr:FlxSprite)
	{
		spr.antialiasing = ClientPrefs.globalAntialiasing;
		spr.scale.set(ART_SCALE, ART_SCALE);
		spr.updateHitbox();
	}

	// the arrow images are full-canvas, so they are cropped to their own pixels here
	function makeArrow(file:String, centerY:Float):FlxSprite
	{
		var full = Paths.image(PATH + file);
		var bmp = full.bitmap;
		var bounds = bmp.getColorBoundsRect(0xFF000000, 0x00000000, false);
		var cropped = new BitmapData(Std.int(bounds.width), Std.int(bounds.height), true, 0);
		cropped.copyPixels(bmp, bounds, new openfl.geom.Point(0, 0));
		var arrow:FlxSprite = new FlxSprite().loadGraphic(cropped);
		arrow.antialiasing = ClientPrefs.globalAntialiasing;
		arrow.scale.set(ARROW_SCALE, ARROW_SCALE);
		arrow.updateHitbox();
		arrow.setPosition(FRAME_X - arrow.width / 2, centerY - arrow.height / 2);
		add(arrow);
		return arrow;
	}

	// 4 frames of chunky TV static with scanlines (160x120 each).
	function makeStatic():BitmapData
	{
		var bmp:BitmapData = new BitmapData(160 * 4, 120, true, 0);
		bmp.lock();
		for (f in 0...4)
			for (y in 0...120)
				for (x in 0...160)
				{
					var v:Int = FlxG.random.int(0, 255);
					var a:Int = (y % 3 == 0) ? 255 : 150;
					bmp.setPixel32(f * 160 + x, y, (a << 24) | (v << 16) | (v << 8) | v);
				}
		bmp.unlock();
		return bmp;
	}

	function makeVignette():BitmapData
	{
		var w:Int = 160;
		var h:Int = 90;
		var bmp:BitmapData = new BitmapData(w, h, true, 0);
		bmp.lock();
		for (y in 0...h)
			for (x in 0...w)
			{
				var dx:Float = (x + 0.5) / w * 2 - 1;
				var dy:Float = (y + 0.5) / h * 2 - 1;
				var d:Float = Math.sqrt(dx * dx * 0.75 + dy * dy);
				var a:Float = FlxMath.bound((d - 0.55) / 0.75, 0, 1);
				bmp.setPixel32(x, y, Std.int(a * a * 200) << 24);
			}
		bmp.unlock();
		return bmp;
	}

	function resetEmber(e:Ember, initial:Bool)
	{
		var s:Float = FlxG.random.float(0.12, 0.38);
		e.spr.scale.set(s, s);
		e.spr.updateHitbox();
		e.baseX = FlxG.random.float(560, FlxG.width);
		e.spr.y = initial ? FlxG.random.float(0, FlxG.height) : FlxG.height + FlxG.random.float(10, 80);
		e.speed = FlxG.random.float(25, 60) * (0.6 + s * 2);
		e.sway = FlxG.random.float(8, 30);
		e.phase = FlxG.random.float(0, Math.PI * 2);
		e.baseAlpha = FlxG.random.float(0.25, 0.75);
		e.spr.angle = FlxG.random.float(0, 360);
	}

	function makeText(x:Float, y:Float, size:Int, color:FlxColor):FlxText
	{
		var t:FlxText = new FlxText(x, y, 0, '', size);
		t.setFormat(Paths.font(STATS_FONT), size, color, LEFT);
		t.antialiasing = ClientPrefs.globalAntialiasing;
		add(t);
		return t;
	}

	function createStats()
	{
		divider = new FlxSprite(STATS_X, DIVIDER_Y).makeGraphic(Std.int(STATS_W), 3, THEME_RED);
		divider.origin.set(0, 0);
		add(divider);

		accLabel = makeText(STATS_X, ACC_Y, 24, THEME_RED);
		accLabel.text = 'ACCURACY';
		accText = makeText(STATS_X, ACC_Y + 26, 48, FlxColor.WHITE);

		accBarBG = new FlxSprite(STATS_X, ACC_Y + 92).makeGraphic(Std.int(STATS_W), 10, 0xFF2A0006);
		add(accBarBG);
		accBar = new FlxSprite(STATS_X, ACC_Y + 92).makeGraphic(Std.int(STATS_W), 10, THEME_RED);
		accBar.origin.set(0, 0);
		add(accBar);

		scoreLabel = makeText(STATS_X, SCORE_Y, 24, THEME_RED);
		scoreLabel.text = 'SCORE';
		scoreText = makeText(STATS_X, SCORE_Y + 26, 48, FlxColor.WHITE);

		hint = new FlxText(0, FlxG.height - 30, 0, 'CTRL - MODIFIERS', 18);
		hint.setFormat(Paths.font('pixel.otf'), 18, 0xFFB0B0B0, RIGHT);
		hint.antialiasing = false;
		hint.x = FlxG.width - hint.width - 18;
		add(hint);
	}

	function artFor(song:FreeplaySong):String
	{
		if (!isRevealed(song.name)) return 'quest';
		if (Paths.fileExists('images/' + PATH + 'pictures/' + song.name + '.png', IMAGE)) return song.name;
		var dashed:String = song.name.split(' ').join('-'); // "Speed Impotent" -> Speed-Impotent.png
		if (Paths.fileExists('images/' + PATH + 'pictures/' + dashed + '.png', IMAGE)) return dashed;
		return 'PlaceHolder';
	}

	// Saved [score, rating] of one difficulty (read straight from the save, nothing is written).
	function statsFor(song:FreeplaySong, diff:Int):Array<Float>
	{
		CoolUtil.difficulties = song.difficulties.copy();
		var key:String = Highscore.formatSong(song.name, diff);
		var score:Float = Highscore.songScores.exists(key) ? Highscore.songScores.get(key) : 0;
		var rating:Float = Highscore.songRating.exists(key) ? Highscore.songRating.get(key) : 0;
		return [score, rating];
	}

	override function update(elapsed:Float)
	{
		if (FlxG.sound.music != null && FlxG.sound.music.volume < 0.7)
			FlxG.sound.music.volume += 0.5 * elapsed;

		if (!selected)
		{
			if (diffPrompt)
				updateDiffPrompt();
			else
			{
				var shift:Int = FlxG.keys.pressed.SHIFT ? 3 : 1;
				if (controls.UI_UP_P) changeSelection(-shift);
				if (controls.UI_DOWN_P) changeSelection(shift);
				if (FlxG.mouse.wheel != 0) changeSelection(-FlxG.mouse.wheel);

				if (controls.BACK)
				{
					selected = true;
					FlxG.sound.play(Paths.sound('cancelMenu'));
					if (changedMusic) FlxG.sound.playMusic(Paths.music('freakyMenu'), 0);
					MusicBeatState.switchState(new MainMenuState());
				}
				else if (FlxG.keys.justPressed.CONTROL)
				{
					persistentUpdate = false;
					openSubState(new GameplayChangersSubstate());
				}
				else if (controls.ACCEPT)
				{
					var song:FreeplaySong = songs[curSelected];
					if (song.difficulties.length > 1)
						openDiffPrompt();
					else
						playSong(song, 0);
				}
			}
		}

		updateMenuBeat(elapsed);
		updateStats(elapsed);
		updateEmbers(elapsed);
		updateFrames(elapsed);
		if (diffPrompt || diffArrowL.visible) updateDiffArrows(elapsed);
		super.update(elapsed);
	}

	override function closeSubState()
	{
		persistentUpdate = true;
		super.closeSubState();
	}

	function changeSelection(change:Int, playSound:Bool = true)
	{
		if (songs.length == 0 || (change != 0 && songs.length == 1)) return; // nowhere to go with one song
		var e:scripting.events.MenuChangeEvent = new scripting.events.MenuChangeEvent(curSelected, FlxMath.wrap(targetScroll + change, 0, songs.length - 1), change);
		e.playMenuSFX = playSound;
		event('onChangeSelection', e);
		if (e.cancelled) return;
		if (e.playMenuSFX && change != 0) FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);

		targetScroll += change;
		curSelected = FlxMath.wrap(targetScroll, 0, songs.length - 1);
		if (e.value != curSelected && e.value >= 0 && e.value < songs.length)
		{
			targetScroll += e.value - curSelected;
			curSelected = e.value;
		}

		// best score / accuracy among the song's difficulties
		var song:FreeplaySong = songs[curSelected];
		intendedScore = 0;
		intendedRating = 0;
		for (i in 0...song.difficulties.length)
		{
			var s:Array<Float> = statsFor(song, i);
			intendedScore = Std.int(Math.max(intendedScore, s[0]));
			intendedRating = Math.max(intendedRating, s[1]);
		}

		if (change != 0)
		{
			// the new picture glitches in, the frame kicks, the name jolts
			glitch = 1;
			flash = 0.55;
			nameKick = 1;
			punchDir = change > 0 ? 1 : -1;
			FlxTween.cancelTweensOf(this, ['punch']);
			punch = 1;
			FlxTween.tween(this, {punch: 0}, 0.6, {ease: FlxEase.elasticOut});
			if (change < 0) kickUp = 1; else kickDown = 1;
		}
	}

	function updateMenuBeat(elapsed:Float)
	{
		if (FlxG.sound.music != null && FlxG.sound.music.playing)
		{
			var bpm:Float = changedMusic ? FREEPLAY_BPM : MainMenuState.PULSE_BPM;
			var offset:Float = changedMusic ? 0 : MainMenuState.MUSIC_OFFSET;
			var beat:Int = Math.floor((FlxG.sound.music.time - offset) / (60000 / bpm));
			if (beat != lastBeat)
			{
				if (lastBeat != -9999) beatBump = 1;
				lastBeat = beat;
			}
		}
		beatBump = Math.max(0, beatBump - elapsed * 3);
	}

	function updateStats(elapsed:Float)
	{
		var k:Float = FlxMath.bound(elapsed * 14, 0, 1);
		lerpScore = FlxMath.lerp(lerpScore, intendedScore, k);
		if (Math.abs(lerpScore - intendedScore) < 1) lerpScore = intendedScore;
		lerpRating = FlxMath.lerp(lerpRating, intendedRating, k);
		if (Math.abs(lerpRating - intendedRating) < 0.0005) lerpRating = intendedRating;

		// Rocodecoco has no '%' glyph, so the accuracy is the bare number under its label
		scoreText.text = Std.string(Math.round(lerpScore));
		accText.text = Std.string(Highscore.floorDecimal(lerpRating * 100, 2));
		accText.color = lerpRating >= 1 ? 0xFFFFD34A : FlxColor.WHITE;
		accBar.scale.x = FlxMath.bound(lerpRating, 0, 1);

		// slide in from the left, out on accept
		var off:Float = -introStats * 520 - outro * 700;
		var a:Float = 1 - introStats;
		divider.x = STATS_X + off;
		divider.scale.x = 1 - introStats;
		for (t in [accLabel, accText, scoreLabel, scoreText]) t.x = STATS_X + off;
		accBarBG.x = accBar.x = STATS_X + off;
		var statObjs:Array<FlxSprite> = [accLabel, accText, scoreLabel, scoreText, accBarBG, accBar, divider];
		for (o in statObjs) o.alpha = a;
		// the score label breathes with the beat
		scoreLabel.color = accLabel.color = FlxColor.interpolate(THEME_RED, 0xFFFF4A5A, beatBump);
		hint.alpha = 0.6 * a * (1 - outro);
	}

	function updateEmbers(elapsed:Float)
	{
		time += elapsed;
		for (e in embers)
		{
			e.spr.y -= e.speed * elapsed * (1 + beatBump * 0.8);
			e.spr.x = e.baseX + Math.sin(time * 1.4 + e.phase) * e.sway;
			e.spr.angle += e.speed * elapsed;
			// fade out near the top
			e.spr.alpha = e.baseAlpha * FlxMath.bound(e.spr.y / 160, 0, 1);
			if (e.spr.y < -40) resetEmber(e, false);
		}
	}

	function updateFrames(elapsed:Float)
	{
		scroll = FlxMath.lerp(scroll, targetScroll, FlxMath.bound(elapsed * 12, 0, 1));
		if (Math.abs(scroll - targetScroll) < 0.001) scroll = targetScroll;

		glitch = Math.max(0, glitch - elapsed / 0.3);
		flash = Math.max(0, flash - elapsed * 3);
		nameKick = Math.max(0, nameKick - elapsed / 0.25);
		kickUp = Math.max(0, kickUp - elapsed * 4);
		kickDown = Math.max(0, kickDown - elapsed * 4);

		var n:Int = songs.length;
		for (i in 0...n)
		{
			// distance to the selected song, wrapped so the list loops
			var d:Float = i - scroll;
			if (n > 1) d -= n * Math.round(d / n);
			var t:Float = Math.min(Math.abs(d), 1);
			var sel:Float = 1 - t;

			var cx:Float = FRAME_X + introFrames * 700 + outro * t * 500;
			var cy:Float = FRAME_Y + d * FRAME_SPACING + Math.sin(time * 2.2) * 5 * sel;
			var sc:Float = FRAME_SCALE * (1 + (0.07 * punch + 0.02 * beatBump) * sel);
			if (i == curSelected && acceptZoom > 0)
			{
				// the chosen art drifts to the middle of the screen and zooms in
				cx = FlxMath.lerp(cx, FlxG.width / 2, acceptZoom);
				cy = FlxMath.lerp(cy, FlxG.height / 2, acceptZoom);
				sc *= 1 + 2.6 * acceptZoom;
			}
			var ang:Float = (punchDir * 3 * punch + Math.sin(time * 1.3) * 0.7) * sel;

			var frame:FlxSprite = frames[i];
			var pic:FlxSprite = pictures[i];
			frame.scale.set(sc, sc);
			pic.scale.set(sc, sc);
			frame.angle = pic.angle = ang;
			frame.setPosition(cx - frame.width / 2, cy - frame.height / 2);
			pic.setPosition(cx - pic.width / 2, cy - pic.height / 2);

			var visible:Bool = Math.abs(d) < 1.6;
			frame.visible = pic.visible = visible;
			frame.alpha = pic.alpha = 1 - outro * t;
			// neighbour frames a little darker; the new picture flickers red while it glitches in
			var shade:Int = Std.int(255 - t * 90);
			frame.color = FlxColor.fromRGB(shade, shade, shade);
			if (i == curSelected && glitch > 0 && FlxG.random.bool(45))
			{
				pic.color = 0xFFFF5A5A;
				pic.x += FlxG.random.float(-14, 14) * glitch;
			}
			else
				pic.color = frame.color;

			if (i == curSelected)
			{
				// static + flash ride on the selected picture
				var w:Float = pic.frameWidth * sc;
				var h:Float = pic.frameHeight * sc;
				for (o in [tvStatic, tvFlash])
				{
					o.scale.set(w / 160, h / 120);
					o.angle = ang;
					o.setPosition(cx - 80, cy - 60);
				}
				tvStatic.alpha = 0.05 + 0.6 * glitch;
				tvFlash.alpha = flash;
			}

			var name:FlxText = names[i];
			var nsc:Float = FlxMath.lerp(1, NAME_SIDE_SCALE, t) * nameFit[i];
			name.scale.set(nsc, nsc);
			name.origin.set(0, name.frameHeight / 2); // FlxText re-centres its origin when it redraws
			// names cascade in one after the other
			var local:Float = FlxMath.bound(introNames - Math.abs(d) * 0.25, 0, 1);
			name.x = NAME_X - local * local * 650 - (i == curSelected ? 0 : outro * (700 + Math.abs(d) * 200));
			name.y = NAME_CY + d * NAME_SPACING - name.frameHeight / 2;
			if (i == curSelected && nameKick > 0)
			{
				name.x += FlxG.random.float(-5, 5) * nameKick;
				name.y += FlxG.random.float(-3, 3) * nameKick;
			}
			name.alpha = 1 - t * 0.55;
			name.color = i == curSelected ? FlxColor.interpolate(FlxColor.WHITE, 0xFFFF2A2A, nameKick) : FlxColor.WHITE;
			name.visible = !diffPrompt && Math.abs(d) < 1.6;
		}

		bar.x = BAR_X - introX * 650;
		barShadow.x = bar.x + 8 + beatBump * 10;
		barShadow.alpha = (0.45 + 0.55 * beatBump) * (1 - introX);

		var arrowX:Float = FRAME_X + introFrames * 700;
		for (arrow in [arrowUp, arrowDown])
		{
			var up:Bool = arrow == arrowUp;
			var kick:Float = up ? kickUp : kickDown;
			var s:Float = ARROW_SCALE * introArrows * (1 + 0.3 * kick);
			arrow.scale.set(s, s);
			arrow.x = arrowX - arrow.width / 2;
			// arrows bob in the direction they point
			var bob:Float = 5 * beatBump + 4 * kick + Math.sin(time * 3) * 2;
			arrow.y = (up ? ARROW_UP_Y - bob : ARROW_DOWN_Y + bob) - arrow.height / 2;
			arrow.alpha = 1 - outro;
		}
	}

	// ---------- difficulty prompt (songs with more than one difficulty) ----------

	function createDiffPrompt()
	{
		diffBox = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		diffBox.alpha = 0;
		diffBox.visible = false;
		add(diffBox);

		diffTitle = new FlxText(0, 200, FlxG.width, 'DIFFICULTY', 40);
		diffTitle.setFormat(Paths.font('pixel.otf'), 40, FlxColor.WHITE, CENTER);
		diffTitle.antialiasing = false;
		diffTitle.visible = false;
		add(diffTitle);

		diffArrowL = new FlxText(0, 0, 0, '>', 56);
		diffArrowL.setFormat(Paths.font('pixel.otf'), 56, 0xFFFF2A2A, CENTER);
		diffArrowL.antialiasing = false;
		diffArrowL.visible = false;
		add(diffArrowL);
		diffArrowR = new FlxText(0, 0, 0, '<', 56);
		diffArrowR.setFormat(Paths.font('pixel.otf'), 56, 0xFFFF2A2A, CENTER);
		diffArrowR.antialiasing = false;
		diffArrowR.visible = false;
		add(diffArrowR);
	}

	function openDiffPrompt()
	{
		var song:FreeplaySong = songs[curSelected];
		clearDiffTexts();
		var count:Int = song.difficulties.length;
		for (i in 0...count)
		{
			var t:FlxSprite = makeDiffImage(song.difficulties[i]);
			t.x = FlxG.width / 2 + (i - (count - 1) / 2) * 480 - t.width / 2;
			t.y = 395 - t.height / 2;
			add(t);
			diffTexts.push(t);

			var lines:Array<String> = [];
			if (song.difficultyInfo != null && song.difficultyInfo[i] != null) lines.push(song.difficultyInfo[i]);
			var s:Array<Float> = statsFor(song, i);
			lines.push(Std.int(s[0]) + '  -  ' + Highscore.floorDecimal(s[1] * 100, 2));
			var y:Float = t.y + t.height + 12;
			for (j in 0...lines.length)
			{
				var size:Int = j == lines.length - 1 ? 20 : 28;
				var info:FlxText = new FlxText(0, y, 0, lines[j], size);
				var last:Bool = j == lines.length - 1;
				info.setFormat(Paths.font(last ? STATS_FONT : 'pixel.otf'), size, last ? 0xFF7A7A7A : 0xFFB0B0B0, CENTER);
				info.antialiasing = false;
				info.x = t.x + t.width / 2 - info.width / 2;
				add(info);
				diffInfos.push(info);
				y += size + 10;
			}
		}

		// fade in: overlay, title drops, options rise one after the other
		diffSelected = 0;
		diffPrompt = true;
		diffBox.visible = diffTitle.visible = true;
		diffArrowL.visible = diffArrowR.visible = true;
		FlxTween.cancelTweensOf(diffBox);
		FlxTween.cancelTweensOf(diffTitle);
		FlxTween.tween(diffBox, {alpha: 0.88}, 0.2);
		diffTitle.alpha = 0;
		diffTitle.y = 190;
		FlxTween.tween(diffTitle, {alpha: 1, y: 230}, 0.35, {ease: FlxEase.expoOut});
		var all:Array<FlxSprite> = diffTexts.concat(diffInfos);
		for (k in 0...all.length)
		{
			var o:FlxSprite = all[k];
			var toY:Float = o.y;
			o.alpha = 0;
			o.y += 40;
			FlxTween.tween(o, {alpha: 1, y: toY}, 0.35, {ease: FlxEase.backOut, startDelay: 0.04 * k});
		}
		for (a in [diffArrowL, diffArrowR]) a.alpha = 0;
		FlxG.sound.play(Paths.sound('scrollMenu'));
		refreshDiffPrompt(false);
	}

	// Difficulty art from images/menudifficulties/ (falls back to text if the image is missing).
	function makeDiffImage(diff:String):FlxSprite
	{
		var key:String = 'menudifficulties/' + Paths.formatToSongPath(diff);
		if (Paths.fileExists('images/' + key + '.png', IMAGE))
		{
			var img:FlxSprite = new FlxSprite().loadGraphic(Paths.image(key));
			img.antialiasing = ClientPrefs.globalAntialiasing;
			return img;
		}
		var t:FlxText = new FlxText(0, 0, 0, diff.toUpperCase(), 56);
		t.setFormat(Paths.font('pixel.otf'), 56, FlxColor.WHITE, CENTER);
		t.antialiasing = false;
		return t;
	}

	function clearDiffTexts()
	{
		for (t in diffTexts.concat(diffInfos))
		{
			FlxTween.cancelTweensOf(t);
			FlxTween.cancelTweensOf(t.scale);
			remove(t);
			t.destroy();
		}
		diffTexts = [];
		diffInfos = [];
	}

	function closeDiffPrompt()
	{
		diffPrompt = false;
		FlxTween.cancelTweensOf(diffBox);
		FlxTween.cancelTweensOf(diffTitle);
		var fading:Array<FlxSprite> = [diffBox, diffTitle, diffArrowL, diffArrowR];
		for (t in diffTexts.concat(diffInfos)) fading.push(t);
		for (o in fading)
		{
			FlxTween.cancelTweensOf(o);
			FlxTween.tween(o, {alpha: 0}, 0.15, {onComplete: function(_) o.visible = false});
		}
	}

	function updateDiffPrompt()
	{
		if (controls.UI_LEFT_P || controls.UI_UP_P)
		{
			diffSelected = FlxMath.wrap(diffSelected - 1, 0, diffTexts.length - 1);
			FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
			refreshDiffPrompt(true);
		}
		if (controls.UI_RIGHT_P || controls.UI_DOWN_P)
		{
			diffSelected = FlxMath.wrap(diffSelected + 1, 0, diffTexts.length - 1);
			FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
			refreshDiffPrompt(true);
		}
		if (controls.BACK)
		{
			FlxG.sound.play(Paths.sound('cancelMenu'));
			closeDiffPrompt();
		}
		else if (controls.ACCEPT)
			playSong(songs[curSelected], diffSelected);
	}

	function refreshDiffPrompt(kick:Bool)
	{
		for (i in 0...diffTexts.length)
		{
			var on:Bool = (i == diffSelected);
			var t:FlxSprite = diffTexts[i];
			t.color = on ? FlxColor.WHITE : 0xFF5A5A5A;
			FlxTween.cancelTweensOf(t.scale);
			if (on && kick)
			{
				t.scale.set(1.35, 1.35);
				FlxTween.tween(t.scale, {x: 1.1, y: 1.1}, 0.35, {ease: FlxEase.elasticOut});
			}
			else
				t.scale.set(on ? 1.1 : 1, on ? 1.1 : 1);
		}
		if (!kick) placeDiffArrows(1);
	}

	// Red "> <" brackets glide to the selected difficulty and bob.
	function placeDiffArrows(k:Float)
	{
		var t:FlxSprite = diffTexts[diffSelected];
		if (t == null) return;
		var bob:Float = Math.sin(time * 6) * 6;
		var lx:Float = t.x - diffArrowL.width - 24 - bob;
		var rx:Float = t.x + t.width + 24 + bob;
		diffArrowL.x = FlxMath.lerp(diffArrowL.x, lx, k);
		diffArrowR.x = FlxMath.lerp(diffArrowR.x, rx, k);
		diffArrowL.y = diffArrowR.y = t.y + t.height / 2 - diffArrowL.height / 2;
	}

	function updateDiffArrows(elapsed:Float)
	{
		if (!diffPrompt) return;
		placeDiffArrows(FlxMath.bound(elapsed * 16, 0, 1));
		for (a in [diffArrowL, diffArrowR])
			a.alpha = Math.min(1, a.alpha + elapsed * 5);
	}

	// ---------- start the song ----------

	function playSong(song:FreeplaySong, diff:Int)
	{
		var e:scripting.events.SelectEvent = event('onSelect', new scripting.events.SelectEvent(song.name, songs.indexOf(song), song.difficulties[diff]));
		if (e.cancelled) return;
		var songLower:String = Paths.formatToSongPath(song.name);
		if (song.mod != null) Paths.currentModDirectory = song.mod;
		CoolUtil.difficulties = song.difficulties.copy();
		var file:String = Highscore.formatSong(songLower, diff);

		selected = true;
		PlayState.SONG = Song.loadFromJson(file, songLower);
		PlayState.isStoryMode = false;
		PlayState.bootedFromFreeplay = true;
		PlayState.storyDifficulty = diff;
		PlayState.storyWeek = 0;

		FlxG.sound.play(Paths.sound('confirmMenu'));
		destroyFreeplayVocals();
		if (FlxG.sound.music != null) FlxG.sound.music.fadeOut(0.5, 0);

		// accept (like the main menu): flash + shake, particles burst out of the art, the other names and the
		// score/accuracy leave to the left, then the art zooms in and the transition starts halfway through the zoom
		flash = 1;
		glitch = 1;
		if (ClientPrefs.flashing)
		{
			FlxG.camera.flash(0xFFAA0000, 0.6);
			if (diffPrompt) FlxFlicker.flicker(diffTexts[diffSelected], 0.8, 0.06, true, false);
		}
		FlxG.camera.shake(0.006, 1.2);
		if (diffPrompt) closeDiffPrompt();
		burstParticles();
		FlxTween.num(0, 1, 0.5, {ease: FlxEase.backIn}, function(v:Float) outro = v);
		// zoom: quick punch-in, then it accelerates into the art while the transition closes
		FlxTween.num(0, 0.22, 0.3, {ease: FlxEase.backOut}, function(v:Float) acceptZoom = v);
		FlxTween.num(0.22, 1, 0.95, {ease: FlxEase.expoIn, startDelay: 0.3}, function(v:Float) acceptZoom = v);
		new FlxTimer().start(0.75, function(_) LoadingState.loadAndSwitchState(new PlayState()));
	}

	// Blood particles bursting out of the chosen song's art.
	function burstParticles()
	{
		var graphic = Paths.image(PATH + 'hit');
		for (i in 0...48)
		{
			var p:FlxSprite = new FlxSprite().loadGraphic(graphic);
			var s:Float = FlxG.random.float(0.18, 0.55);
			p.scale.set(s, s);
			p.updateHitbox();
			p.antialiasing = ClientPrefs.globalAntialiasing;
			var dir:Float = FlxG.random.float(0, Math.PI * 2);
			var speed:Float = FlxG.random.float(250, 800);
			p.x = FRAME_X + Math.cos(dir) * FlxG.random.float(40, 220) - p.width / 2;
			p.y = FRAME_Y + Math.sin(dir) * FlxG.random.float(30, 160) - p.height / 2;
			p.velocity.set(Math.cos(dir) * speed, Math.sin(dir) * speed - 200);
			p.acceleration.y = 950;
			p.angularVelocity = FlxG.random.float(-600, 600);
			p.color = FlxG.random.bool(25) ? 0xFFFF5050 : FlxColor.WHITE;
			add(p);
			FlxTween.tween(p, {alpha: 0}, FlxG.random.float(0.5, 1), {startDelay: FlxG.random.float(0.15, 0.45), onComplete: function(_) p.kill()});
		}
	}

	public static function chartExists(folder:String, file:String):Bool
	{
		#if sys
		#if MODS_ALLOWED
		if (FileSystem.exists(Paths.modsJson(folder + '/' + file))) return true;
		#end
		return FileSystem.exists(Paths.json(folder + '/' + file));
		#else
		return openfl.utils.Assets.exists(Paths.json(folder + '/' + file));
		#end
	}

	// ---------- progress (saved in the game save) ----------

	// Called by PlayState when a song is finished: its name and art show up in freeplay.
	public static function markPlayed(song:String)
	{
		var key:String = Paths.formatToSongPath(song);
		var played:Array<String> = FlxG.save.data.freeplayPlayed;
		if (played == null) played = [];
		if (!played.contains(key))
		{
			played.push(key);
			FlxG.save.data.freeplayPlayed = played;
			FlxG.save.flush();
		}
	}

	// Called by PlayState when a song is finished without misses: its freeplay frame becomes the purple one.
	public static function markFullCombo(song:String)
	{
		var key:String = Paths.formatToSongPath(song);
		var fc:Array<String> = FlxG.save.data.freeplayFC;
		if (fc == null) fc = [];
		if (!fc.contains(key))
		{
			fc.push(key);
			FlxG.save.data.freeplayFC = fc;
			FlxG.save.flush();
		}
	}

	public static function isFullCombo(song:String):Bool
	{
		var fc:Array<String> = FlxG.save.data.freeplayFC;
		return fc != null && fc.contains(Paths.formatToSongPath(song));
	}

	// Dev build: every song shows its art and name. Set to false for release to lock unplayed songs ("???" + quest art).
	public static inline var DEV_BUILD:Bool = true;

	static function isRevealed(song:String):Bool
		return DEV_BUILD || isPlayed(song);

	public static function isPlayed(song:String):Bool
	{
		var played:Array<String> = FlxG.save.data.freeplayPlayed;
		return played != null && played.contains(Paths.formatToSongPath(song));
	}

	// Secret songs are listed after their code was typed in the sound test or in the main menu.
	public static function unlock(song:String)
	{
		var unlocked:Array<String> = FlxG.save.data.freeplayUnlocked;
		if (unlocked == null) unlocked = [];
		var key:String = Paths.formatToSongPath(song);
		if (!unlocked.contains(key))
		{
			unlocked.push(key);
			FlxG.save.data.freeplayUnlocked = unlocked;
			FlxG.save.flush();
		}
	}

	// Song won for real, from start to end (no botplay/practice).
	public static function markBeaten(song:String)
	{
		var beaten:Array<String> = FlxG.save.data.freeplayBeaten;
		if (beaten == null) beaten = [];
		var key:String = Paths.formatToSongPath(song);
		if (!beaten.contains(key))
		{
			beaten.push(key);
			FlxG.save.data.freeplayBeaten = beaten;
			FlxG.save.flush();
		}
	}

	public static function isBeaten(song:String):Bool
	{
		var beaten:Array<String> = FlxG.save.data.freeplayBeaten;
		return beaten != null && beaten.contains(Paths.formatToSongPath(song));
	}

	public static function isUnlocked(song:String):Bool
	{
		var unlocked:Array<String> = FlxG.save.data.freeplayUnlocked;
		return unlocked != null && unlocked.contains(Paths.formatToSongPath(song));
	}

	public static function destroyFreeplayVocals()
	{
		if (vocals != null)
		{
			vocals.stop();
			vocals.destroy();
		}
		vocals = null;
	}
}
