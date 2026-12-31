package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

// Red text on a black screen for a few seconds, then it goes on to the song.
class WarningState extends MusicBeatState
{
	public static inline var DURATION:Float = 10; // seconds on screen
	static inline var FADE:Float = 0.6;

	public static var STORY_TEXT:String = "Warning this Demo Contains,\nScary Creatures, Exe's, Banger songs,\nSome Placeholders and More";
	public static var MIDNIGHT_FRIGHT_TEXT:String = "This Song Contains Rlly Difficult Mechanics\n\nIf you wish to play without them,\nthen you can play the song through freeplay";

	var message:String;
	var next:Void->Void;

	public function new(message:String, next:Void->Void)
	{
		super();
		this.message = message;
		this.next = next;
	}

	override function create()
	{
		persistentUpdate = true;
		if (FlxG.sound.music != null) FlxG.sound.music.stop();

		add(new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK));

		var text:FlxText = new FlxText(60, 0, FlxG.width - 120, message, 40);
		text.setFormat(Paths.font('vcr.ttf'), 40, FlxColor.RED, CENTER);
		text.antialiasing = ClientPrefs.globalAntialiasing;
		text.screenCenter(Y);
		text.alpha = 0;
		add(text);

		FlxTween.tween(text, {alpha: 1}, FADE);
		FlxTween.tween(text, {alpha: 0}, FADE, {startDelay: DURATION - FADE});
		new FlxTimer().start(DURATION, function(_) next());

		super.create();
	}
}
