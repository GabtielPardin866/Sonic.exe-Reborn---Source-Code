package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.addons.display.FlxBackdrop;
import flixel.text.FlxText;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import haxe.Json;
#if desktop
import Discord.DiscordClient;
#end
#if VIDEOS_ALLOWED
import vlc.MP4Handler;
#end
#if sys
import sys.FileSystem;
import sys.io.File;
#end

typedef SoundTestCode =
{
	var pcm:Int;
	var da:Int;
	var type:String; // "song", "image" or "video"
	var value:String; // song name / image path (images/) / video name (videos/)
	@:optional var difficulty:String; // song only, default "Hard"
	@:optional var music:String; // image only: music/ file that plays while it is shown
	@:optional var group:String; // only to keep the json organized, never shown
	@:optional var hidden:Bool; // never listed in the hidden file (found somewhere else)
	@:optional var locked:Bool; // video only: can't be skipped, the game can't be closed until it ends
}

// Sound test ported from Found Files v2 (data/sound-test/scripts.lua): scrolling background,
// its own music. Pick PCM NO. and DA NO., press ENTER.
// Codes are in mods/data/soundTest.json (no coding needed to add one).
// Always open in the main menu. Beating Too Slow in the Story Mode drops the hidden file with the codes.
class SoundTestState extends MusicBeatState
{
	static inline var FONT:String = 'sonic-cd-menu-font.ttf';
	static inline var CODES_FILE:String = 'data/soundTest.json';
	static inline var MAX_NUMBER:Int = 99;
	static inline var TEXT_SIZE:Int = 30;
	static inline var SHADOW_OFFSET:Float = 3;

	// hidden file made after beating Too Slow in the Story Mode (next to the game's exe)
	static inline var HIDDEN_FOLDER:String = 'the others';
	static inline var HIDDEN_FILE:String = 'still waiting.txt';
	static var HIDDEN_MESSAGE:Array<String> = [
		'  I   Enjoyed',
		'                     our   little       Game',
		'              But  the  others',
		'',
		'Are Still',
		'',
		'                          Waiting'
	];

	var pcmValue:Int = 0;
	var daValue:Int = 0;
	var onPcm:Bool = true;
	var busy:Bool = false; // a code is running
	var showing:Bool = false; // an image is on screen
	var deniedCooldown:Float = 0;

	// [shadow, text]
	var pcmLabel:Array<FlxText>;
	var daLabel:Array<FlxText>;
	var pcmNumber:Array<FlxText>;
	var daNumber:Array<FlxText>;
	var white:FlxSprite;
	var shown:FlxSprite;
	var oldTitle:String;

	override function create()
	{
		#if desktop
		DiscordClient.changePresence("In the Sound Test", null);
		#end
		FlxG.mouse.visible = false;
		PlayState.bootedFromSoundTest = false;

		oldTitle = openfl.Lib.application.window.title;
		openfl.Lib.application.window.title = 'Sound Test';

		FlxG.sound.playMusic(Paths.music('Testing'));

		var bg:FlxBackdrop = new FlxBackdrop(Paths.image('soundtest/backgroundScroll'));
		bg.velocity.set(20, 30);
		bg.antialiasing = ClientPrefs.globalAntialiasing;
		add(bg);

		var title:Array<FlxText> = makeText('SOUND TEST', 500, 200);
		title[0].color = FlxColor.BLACK;
		title[1].color = 0xFF0FABF3;

		pcmLabel = makeText('PCM  NO . ', 250, 400);
		daLabel = makeText('DA  NO . ', 750, 400);
		pcmNumber = makeText('0', 475, 400);
		daNumber = makeText('0', 940, 400);

		shown = new FlxSprite();
		shown.visible = false;
		add(shown);

		white = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
		white.alpha = 0;
		add(white);

		refresh();
		super.create();
	}

	override function destroy()
	{
		openfl.Lib.application.window.title = oldTitle;
		super.destroy();
	}

	function makeText(text:String, x:Float, y:Float):Array<FlxText>
	{
		return [for (offset in [SHADOW_OFFSET, 0])
		{
			var t:FlxText = new FlxText(x + offset, y + offset, 0, text, TEXT_SIZE);
			t.setFormat(Paths.font(FONT), TEXT_SIZE, FlxColor.WHITE);
			t.antialiasing = ClientPrefs.globalAntialiasing;
			add(t);
			t;
		}];
	}

	// selected = orange with red shadow, the other = lilac with grey shadow
	function refresh()
	{
		for (t in pcmNumber) t.text = Std.string(pcmValue);
		for (t in daNumber) t.text = Std.string(daValue);
		for (pair in [pcmLabel, pcmNumber, daLabel, daNumber])
		{
			// like the mod, the highlight is only on the labels
			var selected:Bool = (pair == pcmLabel && onPcm) || (pair == daLabel && !onPcm);
			pair[0].color = selected ? 0xFFE81006 : 0xFF6B6C91;
			pair[1].color = selected ? 0xFFF5B10A : 0xFFB1ADF7;
		}
	}

	override function update(elapsed:Float)
	{
		deniedCooldown -= elapsed;

		if (showing)
		{
			if (controls.ACCEPT || controls.BACK) MusicBeatState.switchState(new SoundTestState());
		}
		else if (!busy)
		{
			if (controls.UI_LEFT_P || controls.UI_RIGHT_P)
			{
				onPcm = controls.UI_LEFT_P; // left = PCM, right = DA
				refresh();
			}
			if (controls.UI_UP_P || controls.UI_DOWN_P)
			{
				var change:Int = controls.UI_UP_P ? 1 : -1;
				if (onPcm) pcmValue = wrap(pcmValue + change);
				else daValue = wrap(daValue + change);
				FlxG.sound.play(Paths.sound('scrollMenu'), 0.3);
				refresh();
			}
			if (controls.ACCEPT) tryCode();
			else if (controls.BACK)
			{
				FlxG.sound.play(Paths.sound('cancelMenu'));
				FlxG.sound.playMusic(Paths.music('freakyMenu'));
				MusicBeatState.switchState(new MainMenuState());
			}
		}
		super.update(elapsed);
	}

	static function wrap(v:Int):Int
		return v < 0 ? MAX_NUMBER : (v > MAX_NUMBER ? 0 : v);

	function tryCode()
	{
		var code:SoundTestCode = null;
		for (c in loadCodes())
			if (c.pcm == pcmValue && c.da == daValue) code = c;

		if (code == null || !canRun(code))
		{
			trace('Sound test: denied $pcmValue-$daValue');
			if (deniedCooldown <= 0)
			{
				deniedCooldown = 0.8;
				FlxG.sound.play(Paths.sound('deniedMOMENT'), 0.3);
			}
			return;
		}

		busy = true;
		FlxG.sound.play(Paths.sound('notDeniedMOMENT'), 0.3);
		if (FlxG.sound.music != null) FlxG.sound.music.stop();
		FlxTween.tween(white, {alpha: 1}, 0.4);
		new FlxTimer().start(2, function(_) runCode(code));
	}

	static function canRun(code:SoundTestCode):Bool
	{
		switch (code.type)
		{
			case 'song':
				var song:String = Paths.formatToSongPath(code.value);
				var diff:String = code.difficulty != null ? code.difficulty : 'Hard';
				return Paths.fileExists('data/$song/$song' + (diff == CoolUtil.defaultDifficulty ? '' : '-' + Paths.formatToSongPath(diff)) + '.json', TEXT);
			case 'image':
				return Paths.fileExists('images/' + code.value + '.png', IMAGE);
			case 'video':
				#if (VIDEOS_ALLOWED && sys)
				return FileSystem.exists(Paths.video(code.value));
				#else
				return false;
				#end
		}
		return false;
	}

	function runCode(code:SoundTestCode)
	{
		trace('Sound test: ${code.pcm}-${code.da} -> ${code.type} "${code.value}"');
		switch (code.type)
		{
			case 'song':
				var song:String = Paths.formatToSongPath(code.value);
				CoolUtil.difficulties = [code.difficulty != null ? code.difficulty : 'Hard'];
				PlayState.SONG = Song.loadFromJson(Highscore.formatSong(song, 0), song);
				PlayState.isStoryMode = false;
				PlayState.bootedFromFreeplay = false;
				PlayState.bootedFromSoundTest = true; // beating it comes back here
				PlayState.storyDifficulty = 0;
				PlayState.storyWeek = 0;
				FreeplayState.unlock(code.value); // listed in freeplay from now on
				if (song == 'midnight-fright')
					MusicBeatState.switchState(new WarningState(WarningState.MIDNIGHT_FRIGHT_TEXT, function() LoadingState.loadAndSwitchState(new PlayState())));
				else
					LoadingState.loadAndSwitchState(new PlayState());

			case 'image':
				shown.loadGraphic(Paths.image(code.value));
				var scale:Float = Math.min(FlxG.width / shown.frameWidth, FlxG.height / shown.frameHeight);
				shown.setGraphicSize(Std.int(shown.frameWidth * scale), Std.int(shown.frameHeight * scale));
				shown.updateHitbox();
				shown.screenCenter();
				shown.antialiasing = ClientPrefs.globalAntialiasing;
				shown.visible = true;
				if (code.music != null && Paths.fileExists('music/' + code.music + '.' + Paths.SOUND_EXT, MUSIC))
				{
					FlxG.sound.playMusic(Paths.music(code.music));
					trace('Sound test: music "${code.music}" playing');
				}
				trace('Sound test: image ${shown.frameWidth}x${shown.frameHeight} shown');
				FlxTween.color(white, 0.1, FlxColor.WHITE, FlxColor.BLUE);
				FlxTween.tween(white, {alpha: 0}, 0.2);
				showing = true; // ENTER / ESC goes back

			case 'video':
				#if VIDEOS_ALLOWED
				var video:MP4Handler = code.locked == true ? new LockedVideo() : new MP4Handler();
				video.finishCallback = function() MusicBeatState.switchState(new SoundTestState());
				video.playVideo(Paths.video(code.value));
				#end
		}
	}

	static function loadCodes():Array<SoundTestCode>
	{
		try
		{
			var text:String = Paths.getTextFromFile(CODES_FILE);
			var data:Dynamic = Json.parse(text);
			var codes:Array<SoundTestCode> = data.codes;
			if (codes != null) return codes;
		}
		catch (e:Dynamic)
		{
			trace('Sound test: could not read $CODES_FILE: $e');
		}
		return [];
	}

	// ---------- hidden file: beating Too Slow in the Story Mode ----------

	// Called when the Story Mode is beaten. Writes the hidden file and opens it, every time.
	public static function onStoryBeaten()
	{
		FlxG.save.data.soundTestUnlocked = true;
		FlxG.save.flush();

		#if (sys && windows)
		try
		{
			var folder:String = haxe.io.Path.join([haxe.io.Path.directory(Sys.programPath()), HIDDEN_FOLDER]);
			if (!FileSystem.exists(folder)) FileSystem.createDirectory(folder);
			var file:String = haxe.io.Path.join([folder, HIDDEN_FILE]);
			var oldFile:String = haxe.io.Path.join([folder, 'still waiting.bat']); // older builds made a cmd window
			if (FileSystem.exists(oldFile)) FileSystem.deleteFile(oldFile);
			File.saveContent(file, hiddenFileText()); // rewritten every time, so new codes show up
			lime.system.System.openFile(file);
		}
		catch (e:Dynamic)
		{
			trace('Sound test: could not write the hidden file: $e');
		}
		#end
	}

	// The message, then only the codes (nothing says what they are).
	static function hiddenFileText():String
	{
		var lines:Array<String> = [''].concat(HIDDEN_MESSAGE).concat(['', '', '']);
		for (c in loadCodes())
			if (c.hidden != true && canRun(c)) // not secret, and the song/image/video is in the game
				lines.push(two(c.pcm) + ' ' + two(c.da));
		return lines.join('\r\n') + '\r\n';
	}

	static function two(v:Int):String
		return (v < 10 ? '0' : '') + v;

}

#if VIDEOS_ALLOWED
// Video that has to be watched to the end: ENTER / SPACE don't skip it and closing the window (X, Alt+F4) is ignored.
// It also keeps playing while the game is in the background.
class LockedVideo extends MP4Handler
{
	var oldAutoPause:Bool;

	function blockClose()
		lime.app.Application.current.window.onClose.cancel();

	public function new()
	{
		super();
		oldAutoPause = FlxG.autoPause;
		FlxG.autoPause = false;
		lime.app.Application.current.window.onClose.add(blockClose, false, 1000);
	}

	// MP4Handler pauses when the window loses focus
	override public function pause() {}

	override function update(e:openfl.events.Event)
	{
		// same volume handling as MP4Handler, without the skip keys
		if (FlxG.sound.muted || FlxG.sound.volume <= 0)
			volume = 0;
		else
			volume = FlxG.sound.volume + 0.4;
	}

	override public function finishVideo()
	{
		lime.app.Application.current.window.onClose.remove(blockClose);
		FlxG.autoPause = oldAutoPause;
		super.finishVideo();
	}
}
#end
