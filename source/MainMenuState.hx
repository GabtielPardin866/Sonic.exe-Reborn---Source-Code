package;

#if desktop
import Discord.DiscordClient;
#end
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxCamera;
import flixel.addons.transition.FlxTransitionableState;
import flixel.effects.FlxFlicker;
import flixel.math.FlxMath;
import flixel.math.FlxRect;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.input.keyboard.FlxKey;
import openfl.display.BitmapData;
import openfl.display.BlendMode;
import Achievements;
import editors.MasterEditorMenu;

using StringTools;

// Main menu of Sonic.exe Reborn.
// The art in images/menus/mainmenu/ was drawn on a 1255x707 canvas and is
// stretched to 1280x720 (SX/SY). Button positions are in screen pixels.
class MainMenuState extends MusicBeatState
{
	public static var psychEngineVersion:String = '0.6.2'; //This is also used for Discord RPC
	public static var curSelected:Int = 0;

	// Option name = file name in menus/mainmenu/menuitems/ (<Name>0.png and <Name>1.png)
	var optionShit:Array<String> = [
		'StoryMode',
		'FreePlay',
		'Gallery',
		'SoundTest',
		'Credits',
		'Options'
	];

	// Art canvas -> game screen
	static inline var SX:Float = 1280 / 1255;
	static inline var SY:Float = 720 / 707;

	// Buttons (screen pixels): position of the selected one and diagonal distance between them
	static inline var ITEM_X:Float = 611;
	static inline var ITEM_Y:Float = 408.5;
	static inline var ITEM_STEP_X:Float = -122;
	static inline var ITEM_STEP_Y:Float = 135.5;
	static inline var ITEM_SELECTED_LIFT:Float = 5.5;
	static inline var ITEM_ABOVE_ALPHA:Float = 0.4;

	// Red glow behind the face (screen pixels)
	static inline var FACE_X:Float = 309;
	static inline var FACE_Y:Float = 429;
	static inline var FACE_GLOW_SIZE:Int = 460;

	// Beat of freakyMenu (measured on FreakyMenu.ogg): steady 120 BPM, first beat at 100ms,
	// kick on beats 1 and 3, fade-out from ~128s until the song restarts.
	// The face pulses at half the BPM (60 = 1 pulse per second, on the kicks).
	public static inline var MENU_BPM:Float = 120;
	public static inline var PULSE_BPM:Float = MENU_BPM / 2;
	public static inline var MUSIC_OFFSET:Float = 100;
	static inline var MUSIC_OUTRO:Float = 128100;
	static var BEAT_ACCENT:Array<Float> = [1, 0.85]; // tempo 1 do compasso, tempo 3

	// Floating logo: center of the sign (canvas), max height and tilt, and speed
	static inline var LOGO_CENTER_X:Float = 410;
	static inline var LOGO_CENTER_Y:Float = 92;
	static inline var LOGO_FLOAT_Y:Float = 4;
	static inline var LOGO_FLOAT_ANGLE:Float = 0.6;
	static inline var LOGO_FLOAT_SPEED:Float = 1.3;

	// Secret codes: typing one in the menu opens its song on Hard (data/<song>/ and songs/<song>/)
	//  - unlockNow: the song shows up in freeplay right after the code (Milk)
	//    without it, it only shows up in freeplay after it is beaten (Ultra-Instinct)
	static var SECRET_CODES:Array<{code:String, song:String, unlockNow:Bool}> = [
		{code: 'MILK', song: 'Milk', unlockNow: true}
		// EXEV1 (Ultra-Instinct) is typed during Too Slow: see PlayState.SONG_CODES
	];

	static inline var PATH:String = 'menus/mainmenu/';

	var camGame:FlxCamera;
	var camAchievement:FlxCamera;

	var port:FlxSprite;
	var rack:FlxSprite;
	var logo:FlxSprite;
	var logoBase:Array<Float> = [0, 0];
	var time:Float = 0;
	var faceGlow:FlxSprite;
	var currentPort:String = '';

	var itemIdle:Array<FlxSprite> = [];
	var itemSelected:Array<FlxSprite> = [];
	var itemPos:Array<Float> = [];
	var itemAlpha:Array<Float> = [];
	var itemsIntroX:Float = 0;
	var logoIntroY:Float = 0;
	var itemsLeaveX:Float = 0;

	var faceFlash:Float = 0;
	var lastBeat:Int = -1;
	var beatsSinceFlash:Int = 0;

	var typedCode:String = '';
	var secretActive:Bool = false;
	var selectedSomethin:Bool = false;
	var debugKeys:Array<FlxKey>;

	override function create()
	{
		#if MODS_ALLOWED
		Paths.pushGlobalMods();
		#end
		WeekData.loadTheFirstEnabledMod();
		PlayState.bootedFromSoundTest = false;

		#if desktop
		// Updating Discord Rich Presence
		DiscordClient.changePresence("In the Menus", null);
		#end
		debugKeys = ClientPrefs.copyKey(ClientPrefs.keyBinds.get('debug_1'));

		camGame = new FlxCamera();
		camAchievement = new FlxCamera();
		camAchievement.bgColor.alpha = 0;

		FlxG.cameras.reset(camGame);
		FlxG.cameras.add(camAchievement, false);
		FlxG.cameras.setDefaultDrawTarget(camGame, true);

		transIn = FlxTransitionableState.defaultTransIn;
		transOut = FlxTransitionableState.defaultTransOut;

		persistentUpdate = persistentDraw = true;

		if (FlxG.sound.music == null || !FlxG.sound.music.playing)
			FlxG.sound.playMusic(Paths.music('freakyMenu'), 0);
		Conductor.changeBPM(PULSE_BPM);

		// Background with the animated symbols
		var bg:FlxSprite = new FlxSprite();
		bg.frames = Paths.getSparrowAtlas(PATH + 'MainBG');
		bg.animation.addByPrefix('move', 'Move', 24, true);
		bg.animation.play('move');
		fitToCanvas(bg);
		add(bg);

		// Diagonal red strip where the buttons are
		rack = new FlxSprite().loadGraphic(Paths.image(PATH + 'Buttonrack'));
		fitToCanvas(rack);
		add(rack);

		// Black panel with the face
		port = new FlxSprite();
		add(port);

		// Dark red glow behind the face
		faceGlow = new FlxSprite().loadGraphic(makeRadial(128, 1.8));
		faceGlow.antialiasing = true;
		faceGlow.color = 0xFF6E0000;
		faceGlow.blend = BlendMode.ADD;
		faceGlow.setGraphicSize(FACE_GLOW_SIZE);
		faceGlow.updateHitbox();
		faceGlow.setPosition(FACE_X - faceGlow.width / 2, FACE_Y - faceGlow.height / 2);
		add(faceGlow);

		// Logo
		logo = new FlxSprite().loadGraphic(Paths.image(PATH + 'Logo'));
		fitToCanvas(logo);
		// spins around the center of the sign, keeping the art in the same place
		logo.origin.set(LOGO_CENTER_X, LOGO_CENTER_Y);
		logoBase = [-LOGO_CENTER_X * (1 - SX), -LOGO_CENTER_Y * (1 - SY)];
		logo.setPosition(logoBase[0], logoBase[1]);
		add(logo);

		// Buttons
		for (i in 0...optionShit.length)
		{
			// Locked: uses the grey version from menuitems/locked/
			// (o Freeplay bloqueado vira o cadeado: locked/Locked0 e Locked1)
			var folder:String = PATH + 'menuitems/' + (isLocked(optionShit[i]) ? 'locked/' : '');
			var file:String = (optionShit[i] == 'FreePlay' && isLocked('FreePlay')) ? 'Locked' : optionShit[i];
			var idle:FlxSprite = new FlxSprite().loadGraphic(Paths.image(folder + file + '0'));
			var sel:FlxSprite = new FlxSprite().loadGraphic(Paths.image(folder + file + '1'));
			for (spr in [idle, sel])
			{
				fitToCanvas(spr);
				spr.ID = i;
				add(spr);
			}
			itemIdle.push(idle);
			itemSelected.push(sel);
			itemPos.push(i - curSelected);
			itemAlpha.push(targetAlpha(i));
		}

		// Light vignette over everything
		var vignette:FlxSprite = new FlxSprite().loadGraphic(makeVignette());
		vignette.antialiasing = true;
		vignette.setGraphicSize(FlxG.width, FlxG.height);
		vignette.updateHitbox();
		add(vignette);

		changeItem();
		updateItems(0);

		playIntro();

		#if ACHIEVEMENTS_ALLOWED
		Achievements.loadAchievements();
		var leDate = Date.now();
		if (leDate.getDay() == 5 && leDate.getHours() >= 18) {
			var achieveID:Int = Achievements.getAchievementIndex('friday_night_play');
			if(!Achievements.isAchievementUnlocked(Achievements.achievementsStuff[achieveID][2])) { //It's a friday night. WEEEEEEEEEEEEEEEEEE
				Achievements.achievementsMap.set(Achievements.achievementsStuff[achieveID][2], true);
				giveAchievement();
				ClientPrefs.saveSettings();
			}
		}
		#end

		super.create();
	}

	// Intro animation (no fade: everything slides in)
	//  - the camera zooms out
	//  - the red strip comes from the right, the face panel from the left
	//  - the logo drops from the top with a bounce
	//  - the buttons come from the right just after the strip
	function playIntro()
	{
		camGame.zoom = 1.08;
		FlxTween.tween(camGame, {zoom: 1}, 0.8, {ease: FlxEase.expoOut});

		rack.x = 900;
		FlxTween.tween(rack, {x: 0}, 0.55, {ease: FlxEase.expoOut});

		var faceX:Float = faceGlow.x;
		port.x = -620;
		faceGlow.x = faceX - 620;
		FlxTween.tween(port, {x: 0}, 0.6, {ease: FlxEase.expoOut, startDelay: 0.05});
		FlxTween.tween(faceGlow, {x: faceX}, 0.6, {ease: FlxEase.expoOut, startDelay: 0.05});

		logoIntroY = -280;
		FlxTween.num(logoIntroY, 0, 0.7, {ease: FlxEase.backOut, startDelay: 0.15}, function(v:Float) logoIntroY = v);

		itemsIntroX = 700;
		FlxTween.num(itemsIntroX, 0, 0.5, {ease: FlxEase.quartOut, startDelay: 0.2}, function(v:Float) itemsIntroX = v);
	}

	#if ACHIEVEMENTS_ALLOWED
	// Unlocks "Freaky on a Friday Night" achievement
	function giveAchievement() {
		add(new AchievementObject('friday_night_play', camAchievement));
		FlxG.sound.play(Paths.sound('confirmMenu'), 0.7);
		trace('Giving achievement "friday_night_play"');
	}
	#end

	override function update(elapsed:Float)
	{
		if (FlxG.sound.music != null)
		{
			if (FlxG.sound.music.volume < 0.8)
			{
				FlxG.sound.music.volume += 0.5 * elapsed;
				if(FreeplayState.vocals != null) FreeplayState.vocals.volume += 0.5 * elapsed;
			}
			Conductor.songPosition = FlxG.sound.music.time;
		}

		if (!selectedSomethin)
			checkSecretCode();

		// Ctrl + Shift + F: unlocks Freeplay without beating Too Slow
		if (!selectedSomethin && isLocked('FreePlay') && FlxG.keys.pressed.CONTROL && FlxG.keys.pressed.SHIFT && FlxG.keys.justPressed.F)
			unlockFreeplay();

		if (!selectedSomethin)
		{
			if (controls.UI_UP_P || FlxG.mouse.wheel > 0)
			{
				FlxG.sound.play(Paths.sound('scrollMenu'));
				changeItem(-1);
			}

			if (controls.UI_DOWN_P || FlxG.mouse.wheel < 0)
			{
				FlxG.sound.play(Paths.sound('scrollMenu'));
				changeItem(1);
			}

			if (controls.BACK)
			{
				selectedSomethin = true;
				FlxG.sound.play(Paths.sound('cancelMenu'));
				MusicBeatState.switchState(new TitleState());
			}

			if (controls.ACCEPT)
				selectOption();
			#if desktop
			else if (FlxG.keys.anyJustPressed(debugKeys))
			{
				selectedSomethin = true;
				MusicBeatState.switchState(new MasterEditorMenu());
			}
			#end
		}

		super.update(elapsed);

		updateItems(elapsed);
		updateFace(elapsed);

		// Logo floating very lightly
		time += elapsed;
		logo.y = logoBase[1] + logoIntroY + Math.sin(time * LOGO_FLOAT_SPEED) * LOGO_FLOAT_Y;
		logo.angle = Math.sin(time * LOGO_FLOAT_SPEED * 0.7 + 1) * LOGO_FLOAT_ANGLE;
	}

	function selectOption()
	{
		var choice:String = optionShit[curSelected];
		var target:Void->Void = null;

		var e:scripting.events.SelectEvent = event('onSelectItem', new scripting.events.SelectEvent(choice, curSelected));
		if (e.cancelled) return;
		choice = e.name;

		if (isLocked(choice))
		{
			FlxG.sound.play(Paths.sound('cancelMenu'));
			camGame.shake(0.012, 0.3);
			return;
		}

		switch (choice)
		{
			case 'StoryMode':
				// For now Story Mode goes straight to Too Slow
				startStorySong();
				return;
			case 'FreePlay':
				target = function() MusicBeatState.switchState(new FreeplayState());
			case 'SoundTest':
				target = function() MusicBeatState.switchState(new SoundTestState());
			case 'Credits':
				target = function() MusicBeatState.switchState(new CreditsState());
			case 'Options':
				target = function() LoadingState.loadAndSwitchState(new options.OptionsState());
		}

		if (target == null)
		{
			// Option without a screen yet (Gallery)
			FlxG.sound.play(Paths.sound('cancelMenu'));
			camGame.shake(0.012, 0.3); // the whole screen shakes
			return;
		}

		selectedSomethin = true;
		FlxG.sound.play(Paths.sound('confirmMenu'));

		// The other buttons leave to the right and the chosen one flickers
		FlxTween.num(0, 1400, 0.35, {ease: FlxEase.quadIn}, function(v:Float) itemsLeaveX = v);
		FlxFlicker.flicker(itemSelected[curSelected], 1, 0.06, false, false, function(flick:FlxFlicker) target());
	}

	// Locked options (images in menuitems/locked/):
	//  - Gallery: no screen yet
	//  - FreePlay: unlocked after beating Too Slow
	public static function isLocked(option:String):Bool
	{
		switch (option)
		{
			case 'Gallery':
				return true;
			case 'FreePlay':
				return !FreeplayState.isPlayed(STORY_SONGS[0]);
		}
		return false;
	}

	// Story Mode songs (only Too Slow for now)
	public static var STORY_SONGS:Array<String> = ['Too Slow'];

	function startStorySong()
	{
		CoolUtil.difficulties = CoolUtil.defaultDifficulties.copy();
		var diff:Int = CoolUtil.difficulties.indexOf('Hard');
		var songName:String = Paths.formatToSongPath(STORY_SONGS[0]);
		var file:String = Highscore.formatSong(songName, diff);
		selectedSomethin = true;
		FlxG.sound.play(Paths.sound('confirmMenu'));

		WeekData.reloadWeekFiles(true); // PlayState reads the week name (discord, achievements)
		PlayState.storyPlaylist = [for (song in STORY_SONGS) Paths.formatToSongPath(song)];
		PlayState.isStoryMode = true;
		PlayState.bootedFromFreeplay = false;
		PlayState.storyDifficulty = diff;
		PlayState.storyWeek = 0;
		PlayState.campaignScore = 0;
		PlayState.campaignMisses = 0;
		PlayState.SONG = Song.loadFromJson(file, songName);

		FlxTween.num(0, 1400, 0.35, {ease: FlxEase.quadIn}, function(v:Float) itemsLeaveX = v);
		FlxFlicker.flicker(itemSelected[curSelected], 1, 0.06, false, false, function(flick:FlxFlicker)
		{
			FreeplayState.destroyFreeplayVocals();
			MusicBeatState.switchState(new WarningState(WarningState.STORY_TEXT, function() LoadingState.loadAndSwitchState(new PlayState(), true)));
		});
	}

	function unlockFreeplay()
	{
		FreeplayState.markPlayed(STORY_SONGS[0]);
		var i:Int = optionShit.indexOf('FreePlay');
		var spots:Array<FlxSprite> = [itemIdle[i], itemSelected[i]];
		for (n in 0...2)
		{
			var spr:FlxSprite = spots[n];
			var x:Float = spr.x;
			var y:Float = spr.y;
			spr.loadGraphic(Paths.image(PATH + 'menuitems/FreePlay' + n));
			fitToCanvas(spr);
			spr.setPosition(x, y);
		}
		FlxG.sound.play(Paths.sound('confirmMenu'));
		if (ClientPrefs.flashing) camGame.flash(FlxColor.WHITE, 0.4);
	}

	function changeItem(huh:Int = 0)
	{
		var e:scripting.events.MenuChangeEvent = event('onChangeItem', new scripting.events.MenuChangeEvent(curSelected, FlxMath.wrap(curSelected + huh, 0, optionShit.length - 1), huh));
		if (e.cancelled) return;
		curSelected = e.value;

		for (i in 0...optionShit.length)
		{
			itemIdle[i].visible = (i != curSelected);
			itemSelected[i].visible = (i == curSelected);
		}

		// Each option can have its own face: menus/mainmenu/<Name>Port (png + xml).
		// Falls back to StoryPort when it doesn't exist.
		var portName:String = optionShit[curSelected] + 'Port';
		if (!Paths.fileExists('images/' + PATH + portName + '.xml', openfl.utils.AssetType.TEXT))
			portName = 'StoryPort';

		if (portName != currentPort)
		{
			currentPort = portName;
			port.frames = Paths.getSparrowAtlas(PATH + portName);
			port.animation.addByPrefix('move', 'Move', 12, true);
			port.animation.play('move');
			fitToCanvas(port);

			// The portrait frames are packed edge to edge in the atlas: when stretched with antialiasing, the border
			// picked up the black of the next frame and showed a dark line. Trims 3px from the right and 2px from the bottom.
			var f = port.frames.frames[0];
			port.clipRect = new FlxRect(f.offset.x, f.offset.y, f.frame.width - 3, f.frame.height - 2);
		}
	}

	// Selected: opaque. Below: opaque. Just above: see-through. Further above: hidden.
	function targetAlpha(i:Int):Float
	{
		if (i >= curSelected) return 1;
		if (i == curSelected - 1) return ITEM_ABOVE_ALPHA;
		return 0;
	}

	function updateItems(elapsed:Float)
	{
		var lerpVal:Float = CoolUtil.boundTo(elapsed * 12, 0, 1);

		for (i in 0...optionShit.length)
		{
			itemPos[i] = FlxMath.lerp(itemPos[i], i - curSelected, lerpVal);
			itemAlpha[i] = FlxMath.lerp(itemAlpha[i], targetAlpha(i), lerpVal);
			var d:Float = itemPos[i];

			var x:Float = ITEM_X + d * ITEM_STEP_X + itemsIntroX;
			var y:Float = ITEM_Y + d * ITEM_STEP_Y;
			// the selected one goes up a little
			y -= ITEM_SELECTED_LIFT * Math.max(0, 1 - Math.abs(d));

			if (i != curSelected)
				x += itemsLeaveX;

			for (spr in [itemIdle[i], itemSelected[i]])
			{
				spr.setPosition(x, y);
				spr.alpha = itemAlpha[i];
			}
		}
	}

	static var DIGIT_KEYS:Array<String> = ['ZERO', 'ONE', 'TWO', 'THREE', 'FOUR', 'FIVE', 'SIX', 'SEVEN', 'EIGHT', 'NINE'];

	// Secret codes: typing a code from SECRET_CODES in the menu opens its song.
	function checkSecretCode()
	{
		var key:Int = FlxG.keys.firstJustPressed();
		if (key < 0) return;

		var letter:String = FlxKey.toStringMap.get(key);
		if (letter == null) return;
		// numbers (top row or numpad) become the digit: ONE -> 1
		var digit:Int = DIGIT_KEYS.indexOf(letter.startsWith('NUMPAD') ? letter.substr(6) : letter);
		if (digit > -1) letter = Std.string(digit);
		if (letter.length != 1) return; // only letters and numbers (ignores arrows, enter...)

		typedCode += letter;
		// keeps only the end of what was typed that can still become a code
		while (typedCode.length > 0 && !couldBeCode(typedCode))
			typedCode = typedCode.substr(1);

		if (typedCode == BANANA_CODE)
		{
			typedCode = '';
			showBanana();
			return;
		}

		for (secret in SECRET_CODES)
		{
			if (typedCode == secret.code)
			{
				typedCode = '';
				startSecretSong(secret.song, secret.unlockNow);
				return;
			}
		}
	}

	function couldBeCode(typed:String):Bool
	{
		if (BANANA_CODE.startsWith(typed)) return true;
		for (secret in SECRET_CODES)
			if (secret.code.startsWith(typed)) return true;
		return false;
	}

	// BANANA: the banana Sonic pops up in the middle of the screen for a second with its sound
	static inline var BANANA_CODE:String = 'BANANA';

	function showBanana()
	{
		FlxG.sound.play(Paths.sound('oh_banana'));
		var banana:FlxSprite = new FlxSprite().loadGraphic(Paths.image('idk/bananos'));
		banana.cameras = [camAchievement];
		banana.antialiasing = ClientPrefs.globalAntialiasing;
		banana.screenCenter();
		banana.scale.set(0.2, 0.2);
		add(banana);
		FlxTween.tween(banana.scale, {x: 1, y: 1}, 0.25, {ease: FlxEase.backOut});
		FlxTween.tween(banana, {alpha: 0}, 0.4, {startDelay: 1.6, onComplete: function(_)
		{
			remove(banana, true);
			banana.destroy();
		}});
	}

	function startSecretSong(song:String, unlockNow:Bool)
	{
		var songName:String = Paths.formatToSongPath(song);

		// Always on Hard: data/<song>/<song>-hard.json
		CoolUtil.difficulties = CoolUtil.defaultDifficulties.copy();
		var diff:Int = CoolUtil.difficulties.indexOf('Hard');
		var file:String = Highscore.formatSong(songName, diff);
		selectedSomethin = true;
		secretActive = true;
		if (unlockNow) FreeplayState.unlock(song); // Milk shows up in freeplay after the code

		PlayState.SONG = Song.loadFromJson(file, songName);
		PlayState.isStoryMode = false;
		PlayState.bootedFromFreeplay = false;
		PlayState.storyDifficulty = diff;
		PlayState.storyWeek = 0;

		// The music cuts, the face turns red, the screen shakes and goes dark
		if (FlxG.sound.music != null) FlxG.sound.music.stop();
		FreeplayState.destroyFreeplayVocals();
		FlxG.sound.play(Paths.sound('confirmMenu'));

		for (i in 0...optionShit.length)
		{
			itemIdle[i].visible = false;
			itemSelected[i].visible = false;
		}
		if (ClientPrefs.flashing)
			camGame.flash(0xFFAA0000, 0.6);
		camGame.shake(0.006, 1.2);
		camGame.fade(FlxColor.BLACK, 1.4, false, function() LoadingState.loadAndSwitchState(new PlayState()));
	}

	function updateFace(elapsed:Float)
	{
		if (secretActive)
		{
			port.color = 0xFFFF3030;
			faceGlow.alpha = 0.95;
			return;
		}

		// Song position in pulses (half the BPM; the first one lands on MUSIC_OFFSET ms)
		var beatPos:Float = (Conductor.songPosition - MUSIC_OFFSET) / (60000 / PULSE_BPM);
		var beat:Int = Math.floor(beatPos);
		var frac:Float = beatPos - beat;

		if (beat != lastBeat)
		{
			if (beat > lastBeat && beat >= 0)
				onMusicBeat(beat);
			lastBeat = beat; // when the song restarts the number goes back to 0
		}

		// Everything gets weaker during the fade-out at the end of the song
		var level:Float = 1;
		if (FlxG.sound.music != null && FlxG.sound.music.time > MUSIC_OUTRO)
			level = 0.3;

		// Pulse: lights up on the kick and fades until the next one, a bit stronger at the start of the bar
		var pulse:Float = 0;
		if (beat >= 0)
			pulse = BEAT_ACCENT[beat % 2] * Math.pow(1 - frac, 3) * level;

		var flashing:Bool = faceFlash > 0;
		if (flashing) faceFlash -= elapsed;
		port.color = flashing ? 0xFFFF5A5A : FlxColor.WHITE;

		faceGlow.alpha = CoolUtil.boundTo(0.22 + pulse * 0.4 + (flashing ? 0.2 : 0), 0, 0.65);
	}

	// Called exactly on every beat of the song.
	function onMusicBeat(beat:Int)
	{
		// The lines of the face only turn red on a pulse (more likely at the start of the bar)
		beatsSinceFlash++;
		var chance:Float = (beat % 2 == 0) ? 25 : 12;
		if (beatsSinceFlash >= 2 && FlxG.random.bool(chance))
		{
			faceFlash = (beat % 2 == 0) ? 0.3 : 0.22;
			beatsSinceFlash = 0;
		}
	}

	// Scales the art from the 1255x707 canvas to 1280x720, with the top left corner at (0, 0).
	function fitToCanvas(spr:FlxSprite)
	{
		spr.antialiasing = ClientPrefs.globalAntialiasing;
		spr.scale.set(SX, SY);
		spr.updateHitbox();
		spr.offset.set(0, 0);
		spr.origin.set(0, 0);
		spr.setPosition(0, 0);
	}

	// White radial blob (the color is applied on the sprite).
	static function makeRadial(size:Int, falloff:Float):BitmapData
	{
		var bmp:BitmapData = new BitmapData(size, size, true, 0);
		var c:Float = (size - 1) / 2;
		bmp.lock();
		for (y in 0...size)
			for (x in 0...size)
			{
				var d:Float = Math.sqrt((x - c) * (x - c) + (y - c) * (y - c)) / c;
				var a:Float = Math.pow(Math.max(0, 1 - d), falloff);
				bmp.setPixel32(x, y, (Std.int(a * 255) << 24) | 0xFFFFFF);
			}
		bmp.unlock();
		return bmp;
	}

	// Soft vignette, made in low resolution and stretched to the screen.
	static function makeVignette():BitmapData
	{
		var w:Int = 320;
		var h:Int = 180;
		var bmp:BitmapData = new BitmapData(w, h, true, 0);
		bmp.lock();
		for (y in 0...h)
			for (x in 0...w)
			{
				var nx:Float = (x + 0.5) / w * 2 - 1;
				var ny:Float = (y + 0.5) / h * 2 - 1;
				var d:Float = Math.sqrt(nx * nx * 0.8 + ny * ny * 1.1) / Math.sqrt(1.9);
				var t:Float = CoolUtil.boundTo((d - 0.35) / 0.65, 0, 1);
				var a:Float = t * t * (3 - 2 * t) * 0.58;
				bmp.setPixel32(x, y, Std.int(a * 255) << 24);
			}
		bmp.unlock();
		return bmp;
	}
}
