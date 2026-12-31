package;

import flixel.FlxG;
import flixel.FlxState;
#if VIDEOS_ALLOWED
import vlc.MP4Handler;
#end
#if sys
import sys.FileSystem;
#end

// Plays the mod's intro video (assets/videos/Introexe.mp4) once when the game boots,
// then goes to the title screen. Enter / Space skips it.
class IntroVideoState extends FlxState
{
	static inline var VIDEO:String = 'Introexe';

	var done:Bool = false;

	override function create()
	{
		super.create();
		FlxG.mouse.visible = false;

		#if VIDEOS_ALLOWED
		var path:String = Paths.video(VIDEO);
		#if sys
		var exists:Bool = FileSystem.exists(path);
		#else
		var exists:Bool = openfl.utils.Assets.exists(path);
		#end
		if (exists)
		{
			var video:MP4Handler = new MP4Handler();
			video.finishCallback = goToTitle;
			video.playVideo(path);
			return;
		}
		trace('Intro video not found: ' + path);
		#end

		goToTitle();
	}

	function goToTitle()
	{
		if (done) return;
		done = true;
		FlxG.switchState(new TitleState());
	}
}
