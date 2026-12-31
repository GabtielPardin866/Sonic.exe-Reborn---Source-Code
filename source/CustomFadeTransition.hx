package;

import flixel.FlxCamera;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.math.FlxMath;
import flixel.math.FlxRect;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import openfl.display.BitmapData;
import openfl.display.Shape;
import flixel.FlxState;
import scripting.Script;
import scripting.MusicBeatTransition;
import scripting.events.CancellableEvent;
import scripting.events.TransitionCreationEvent;

// Screen transition with Sonic.exe colors.
// Three diagonal bands:
//  - left band  (dark red):  wipes in top -> bottom, leaves through the bottom
//  - middle band (black):    wipes in bottom -> top, leaves through the top
//  - right band (blood red): wipes in top -> bottom, leaves through the bottom
// Cover (isTransIn = false): left, middle, right, then finishCallback (state switch).
// Reveal (isTransIn = true): left, right, middle.
class CustomFadeTransition extends MusicBeatSubstate {
	public static var finishCallback:Void->Void;
	private var leTween:FlxTween = null;
	public static var nextCamera:FlxCamera;
	var isTransIn:Bool = false;

	// State being loaded (set right before covering the screen).
	public static var nextState:FlxState = null;

	// script side (see scripting.MusicBeatTransition)
	public var transitionScript:Script = null;
	public var transOut:Bool;
	public var newState:FlxState;
	public var transitionCamera:FlxCamera;
	var finished:Bool = false;

	// Colorway
	static inline var COLOR_LEFT:Int = 0xFF6E000C;
	static inline var COLOR_MIDDLE:Int = 0xFF060606;
	static inline var COLOR_RIGHT:Int = 0xFFC4001F;

	// Diagonals measured on the reference (1280x720): x = A - SLOPE * y
	static inline var LINE_1:Float = 640;
	static inline var LINE_2:Float = 1360;
	static inline var SLOPE:Float = 0.98;

	// Start/end of each band inside the transition (0..1): [left, middle, right]
	static var COVER_TIMES:Array<Array<Float>> = [[0, 0.55], [0.2, 0.75], [0.45, 1]];
	static var REVEAL_TIMES:Array<Array<Float>> = [[0, 0.5], [0.45, 1], [0.2, 0.7]];

	var bands:Array<FlxSprite> = [];
	var clips:Array<FlxRect> = [];
	var progress:Float = 0;
	var bandW:Int;
	var bandH:Int;

	public function new(duration:Float, isTransIn:Bool) {
		super(false);

		this.isTransIn = isTransIn;
		transOut = !isTransIn;
		newState = isTransIn ? null : nextState;
		nextState = null;

		if (MusicBeatTransition.script != null && MusicBeatTransition.script.length > 0) {
			transitionScript = Script.fromKey(MusicBeatTransition.script);
			transitionCamera = new FlxCamera();
			transitionCamera.bgColor = 0;
			FlxG.cameras.add(transitionCamera, false);
			cameras = [transitionCamera];
			transitionScript.setParent(this);
			transitionScript.load();
			var e:TransitionCreationEvent = new TransitionCreationEvent(transOut, newState);
			transitionScript.call('create', [e]);
			if (e.newState != null) newState = e.newState;
			if (e.cancelled) {
				nextCamera = null;
				return;
			}
		}

		var zoom:Float = CoolUtil.boundTo(FlxG.camera.zoom, 0.05, 1);
		bandW = Std.int(FlxG.width / zoom);
		bandH = Std.int(FlxG.height / zoom);

		var sx:Float = bandW / 1280;
		var sy:Float = bandH / 720;
		var bottom:Float = 720;
		var l1Bottom:Float = LINE_1 - SLOPE * bottom;
		var l2Bottom:Float = LINE_2 - SLOPE * bottom;
		// 1px overlap on the shared edges so no seam shows between the bands
		var shapes:Array<Array<Float>> = [
			[-200, 0, LINE_1 + 1, 0, l1Bottom + 1, bottom, -200, bottom],
			[LINE_1, 0, LINE_2, 0, l2Bottom, bottom, l1Bottom, bottom],
			[LINE_2 - 1, 0, 1600, 0, 1600, bottom, l2Bottom - 1, bottom]
		];
		var colors:Array<Int> = [COLOR_LEFT, COLOR_MIDDLE, COLOR_RIGHT];

		for (i in 0...3) {
			var band:FlxSprite = new FlxSprite().loadGraphic(drawPolygon(shapes[i], colors[i], sx, sy));
			band.scrollFactor.set();
			band.x = -(bandW - FlxG.width) / 2;
			band.y = -(bandH - FlxG.height) / 2;
			var clip:FlxRect = new FlxRect(0, 0, bandW, 0);
			band.clipRect = clip;
			if(nextCamera != null) band.cameras = [nextCamera];
			bands.push(band);
			clips.push(clip);
			add(band);
		}
		nextCamera = null;

		if(isTransIn) {
			updateBands();
			FlxTween.num(0, 1, duration * 0.7, null, function(v:Float) {
				progress = v;
				updateBands();
			}).onComplete = function(twn:FlxTween) finish();
		} else {
			updateBands();
			leTween = FlxTween.num(0, 1, duration * 0.75, null, function(v:Float) {
				progress = v;
				updateBands();
			});
			leTween.onComplete = function(twn:FlxTween) {
				leTween = null;
				finish();
			};
		}
		if (transitionScript != null) transitionScript.call('postCreate', [new TransitionCreationEvent(transOut, newState)]);
	}

	// Ends the transition: switches the state when covering, closes it when revealing.
	public function finish() {
		if (finished) return;
		if (transitionScript != null) {
			var e:CancellableEvent = new CancellableEvent();
			transitionScript.call('onFinish', [e]);
			if (e.cancelled) return;
		}
		finished = true;
		if (isTransIn) close();
		else if (finishCallback != null) finishCallback();
		if (transitionScript != null) transitionScript.call('onPostFinish');
	}

	override function update(elapsed:Float) {
		if (transitionScript != null) transitionScript.call('update', [elapsed]);
		super.update(elapsed);
		if (transitionScript != null) transitionScript.call('postUpdate', [elapsed]);
	}

	function updateBands() {
		var times:Array<Array<Float>> = isTransIn ? REVEAL_TIMES : COVER_TIMES;
		for (i in 0...3) {
			var t:Float = FlxMath.bound((progress - times[i][0]) / (times[i][1] - times[i][0]), 0, 1);
			var fromTop:Bool = (i != 1); // left/right bands move downwards, the middle one upwards
			var clip:FlxRect = clips[i];
			if(!isTransIn) {
				var shown:Float = bandH * FlxEase.quadOut(t);
				clip.set(0, fromTop ? 0 : bandH - shown, bandW, shown);
			} else {
				var gone:Float = bandH * FlxEase.quadIn(t);
				clip.set(0, fromTop ? gone : 0, bandW, bandH - gone);
			}
			bands[i].clipRect = clip;
		}
	}

	function drawPolygon(points:Array<Float>, color:Int, sx:Float, sy:Float):BitmapData {
		var shape:Shape = new Shape();
		shape.graphics.beginFill(color & 0xFFFFFF, 1);
		shape.graphics.moveTo(points[0] * sx, points[1] * sy);
		var i:Int = 2;
		while(i < points.length) {
			shape.graphics.lineTo(points[i] * sx, points[i + 1] * sy);
			i += 2;
		}
		shape.graphics.endFill();
		var bitmap:BitmapData = new BitmapData(bandW, bandH, true, 0);
		bitmap.draw(shape);
		return bitmap;
	}

	override function destroy() {
		if(leTween != null) {
			finishCallback();
			leTween.cancel();
		}
		if (transitionScript != null) {
			transitionScript.call('destroy');
			transitionScript.destroy();
			transitionScript = null;
		}
		if (transitionCamera != null && isTransIn && FlxG.cameras.list.contains(transitionCamera))
			FlxG.cameras.remove(transitionCamera);
		super.destroy();
	}
}
