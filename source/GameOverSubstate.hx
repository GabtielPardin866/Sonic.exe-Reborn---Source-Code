package;

import flixel.FlxG;
import flixel.FlxObject;
import flixel.FlxSubState;
import flixel.math.FlxMath;
import flixel.math.FlxPoint;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import scripting.Script;
import scripting.ModFlags;
import scripting.events.CancellableEvent;

class GameOverSubstate extends MusicBeatSubstate
{
	public var boyfriend:Boyfriend;
	var camFollow:FlxPoint;
	var camFollowPos:FlxObject;
	var updateCamera:Bool = false;
	var playingDeathSound:Bool = false;

	var stageSuffix:String = "";

	public static var characterName:String = 'bf-dead';
	public static var deathSoundName:String = 'fnf_loss_sfx';
	public static var loopSoundName:String = 'gameOver';
	public static var endSoundName:String = 'gameOverEnd';

	public static var instance:GameOverSubstate;

	// Script used by the game over screen (`data/config/flags.ini` -> DEFAULT_GAMEOVER_SCRIPT, or set it from a song script).
	// Callbacks: create(event) (cancel it to skip the default death animation/sounds), postCreate, update, postUpdate,
	// beatHit, onRetry(event), onExit(event), destroy.
	public static var script:String = '';
	public var gameOverScript:Script;
	// true when the game over script cancelled the default screen.
	public var customGameOver:Bool = false;

	public static function resetVariables() {
		characterName = 'bf-dead';
		deathSoundName = 'fnf_loss_sfx';
		loopSoundName = 'gameOver';
		endSoundName = 'gameOverEnd';
		script = '';
		PauseSubState.script = '';
	}

	override function create()
	{
		instance = this;
		PlayState.instance.callOnLuas('onGameOverStart', []);

		super.create();
	}

	public function new(x:Float, y:Float, camX:Float, camY:Float)
	{
		super(true, 'GameOverSubstate');

		PlayState.instance.setOnLuas('inGameOver', true);

		Conductor.songPosition = 0;

		var scriptKey:String = (script != null && script.length > 0) ? script : ModFlags.DEFAULT_GAMEOVER_SCRIPT;
		if (scriptKey != null && scriptKey.length > 0)
		{
			gameOverScript = Script.fromKey(scriptKey);
			gameOverScript.setParent(this);
			gameOverScript.load();
			var e:CancellableEvent = new CancellableEvent();
			gameOverScript.call('create', [e]);
			customGameOver = e.cancelled;
		}
		if (customGameOver)
		{
			camFollow = new FlxPoint();
			camFollowPos = new FlxObject(0, 0, 1, 1);
			gameOverScript.call('postCreate');
			return;
		}

		boyfriend = new Boyfriend(x, y, characterName);
		boyfriend.x += boyfriend.positionArray[0];
		boyfriend.y += boyfriend.positionArray[1];
		add(boyfriend);

		camFollow = new FlxPoint(boyfriend.getGraphicMidpoint().x, boyfriend.getGraphicMidpoint().y);

		FlxG.sound.play(Paths.sound(deathSoundName));
		Conductor.changeBPM(100);
		// FlxG.camera.followLerp = 1;
		// FlxG.camera.focusOn(FlxPoint.get(FlxG.width / 2, FlxG.height / 2));
		FlxG.camera.scroll.set();
		FlxG.camera.target = null;

		boyfriend.playAnim('firstDeath');

		camFollowPos = new FlxObject(0, 0, 1, 1);
		camFollowPos.setPosition(FlxG.camera.scroll.x + (FlxG.camera.width / 2), FlxG.camera.scroll.y + (FlxG.camera.height / 2));
		add(camFollowPos);
		if (gameOverScript != null) gameOverScript.call('postCreate');
	}

	var isFollowingAlready:Bool = false;
	override function update(elapsed:Float)
	{
		if (gameOverScript != null) gameOverScript.call('update', [elapsed]);
		super.update(elapsed);
		if (customGameOver)
		{
			gameOverScript.call('postUpdate', [elapsed]);
			return;
		}

		PlayState.instance.callOnLuas('onUpdate', [elapsed]);
		if(updateCamera) {
			var lerpVal:Float = CoolUtil.boundTo(elapsed * 0.6, 0, 1);
			camFollowPos.setPosition(FlxMath.lerp(camFollowPos.x, camFollow.x, lerpVal), FlxMath.lerp(camFollowPos.y, camFollow.y, lerpVal));
		}

		if (controls.ACCEPT)
		{
			endBullshit();
		}

		if (controls.BACK)
			exitToMenu();

		updateDeathAnim();

		if (FlxG.sound.music.playing)
		{
			Conductor.songPosition = FlxG.sound.music.time;
		}
		PlayState.instance.callOnLuas('onUpdatePost', [elapsed]);
		if (gameOverScript != null) gameOverScript.call('postUpdate', [elapsed]);
	}

	// Leaves to the menus (fires `onExit`, cancellable).
	public function exitToMenu()
	{
		var e:CancellableEvent = new CancellableEvent();
		if (gameOverScript != null) gameOverScript.call('onExit', [e]);
		event('onExit', e);
		if (e.cancelled) return;
		{
			FlxG.sound.music.stop();
			PlayState.deathCounter = 0;
			PlayState.seenCutscene = false;
			PlayState.chartingMode = false;

			WeekData.loadTheFirstEnabledMod();
			if (PlayState.isStoryMode)
				MusicBeatState.switchState(new MainMenuState());
			else
				MusicBeatState.switchState(new FreeplayState());

			FlxG.sound.playMusic(Paths.music('freakyMenu'));
			PlayState.instance.callOnLuas('onGameOverConfirm', [false]);
		}
	}

	function updateDeathAnim()
	{
		if (boyfriend.animation.curAnim != null && boyfriend.animation.curAnim.name == 'firstDeath')
		{
			if(boyfriend.animation.curAnim.curFrame >= 12 && !isFollowingAlready)
			{
				FlxG.camera.follow(camFollowPos, LOCKON, 1);
				updateCamera = true;
				isFollowingAlready = true;
			}

			if (boyfriend.animation.curAnim.finished && !playingDeathSound)
			{
				if (PlayState.SONG.stage == 'tank')
				{
					playingDeathSound = true;
					coolStartDeath(0.2);
					
					var exclude:Array<Int> = [];
					//if(!ClientPrefs.cursing) exclude = [1, 3, 8, 13, 17, 21];

					FlxG.sound.play(Paths.sound('jeffGameover/jeffGameover-' + FlxG.random.int(1, 25, exclude)), 1, false, null, true, function() {
						if(!isEnding)
						{
							FlxG.sound.music.fadeIn(0.2, 1, 4);
						}
					});
				}
				else
				{
					coolStartDeath();
				}
				boyfriend.startedDeath = true;
			}
		}
	}

	override function beatHit()
	{
		super.beatHit();
		if (gameOverScript != null) gameOverScript.call('beatHit', [curBeat]);

		//FlxG.log.add('beat');
	}

	var isEnding:Bool = false;

	function coolStartDeath(?volume:Float = 1):Void
	{
		FlxG.sound.playMusic(Paths.music(loopSoundName), volume);
	}

	override function destroy()
	{
		if (gameOverScript != null)
		{
			gameOverScript.call('destroy');
			gameOverScript.destroy();
			gameOverScript = null;
		}
		super.destroy();
	}

	// Retries the song (fires `onRetry`, cancellable).
	public function endBullshit():Void
	{
		if (!isEnding)
		{
			var e:CancellableEvent = new CancellableEvent();
			if (gameOverScript != null) gameOverScript.call('onRetry', [e]);
			event('onRetry', e);
			if (e.cancelled) return;
			isEnding = true;
			boyfriend.playAnim('deathConfirm', true);
			FlxG.sound.music.stop();
			FlxG.sound.play(Paths.music(endSoundName));
			new FlxTimer().start(0.7, function(tmr:FlxTimer)
			{
				FlxG.camera.fade(FlxColor.BLACK, 2, false, function()
				{
					MusicBeatState.resetState();
				});
			});
			PlayState.instance.callOnLuas('onGameOverConfirm', [true]);
		}
	}
}
