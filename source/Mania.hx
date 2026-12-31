package;

// Key-count helpers for 4K / 6K charts.
// A chart is 6K when its json has "keyCount": 6; anything else is the usual 4K.
//
// 6K lane layout (per side): L1, U, R1, L2, D, R2
class Mania
{
	public static inline var SKIN_6K:String = '6k_assets';

	// Sprite prefixes inside 6k_assets.xml for each 6K lane (note, "X hold", "X tail", "X press", "X confirm").
	// note colors: purple, green, red, yellow, violet (down), dark blue
	public static var LETTERS_6K:Array<String> = ['A', 'C', 'D', 'F', 'G', 'I'];
	// Gray receptor sprite for each 6K lane.
	public static var STATICS_6K:Array<String> = ['arrowLEFT', 'arrowUP', 'arrowRIGHT', 'arrowLEFT', 'arrowDOWN', 'arrowRIGHT'];
	// 4K direction (0 left, 1 down, 2 up, 3 right) each 6K lane stands for: sing animations, splashes, hitsound colors.
	public static var DIRS_6K:Array<Int> = [0, 2, 3, 0, 1, 3];
	// ClientPrefs.keyBinds entries for the 6K lanes.
	public static var BINDS_6K:Array<String> = ['note6k_0', 'note6k_1', 'note6k_2', 'note6k_3', 'note6k_4', 'note6k_5'];

	public static var SING_4K:Array<String> = ['singLEFT', 'singDOWN', 'singUP', 'singRIGHT'];
	public static var SING_6K:Array<String> = ['singLEFT', 'singUP', 'singRIGHT', 'singLEFT', 'singDOWN', 'singRIGHT'];

	public static inline var SCALE_4K:Float = 0.7;
	public static inline var SCALE_6K:Float = 0.6;

	// Key count of the song being played / charted.
	public static var keys(get, never):Int;
	static function get_keys():Int
		return is6K ? 6 : 4;

	public static var is6K(get, never):Bool;
	static function get_is6K():Bool
		return PlayState.SONG != null && PlayState.SONG.keyCount == 6;

	// Scale of note sprites for the current key count.
	public static var noteScale(get, never):Float;
	static function get_noteScale():Float
		return is6K ? SCALE_6K : SCALE_4K;

	// 4K direction of a lane (for sing animations, splash colors, etc).
	public static function dir(data:Int):Int
	{
		if(data < 0) return data;
		return is6K ? DIRS_6K[data % 6] : data % 4;
	}

	public static function singAnims():Array<String>
		return (is6K ? SING_6K : SING_4K).copy();

	// Key binds for each lane of the current key count.
	public static function keyBinds():Array<Array<flixel.input.keyboard.FlxKey>>
	{
		var names:Array<String> = is6K ? BINDS_6K : ['note_left', 'note_down', 'note_up', 'note_right'];
		return [for (name in names) ClientPrefs.copyKey(ClientPrefs.keyBinds.get(name))];
	}

	// Lane of one side converted between key counts (4K L,D,U,R <-> 6K L1,U,R1,L2,D,R2).
	public static function convertLane(lane:Int, from:Int, to:Int):Int
	{
		if(from == to) return lane;
		if(from == 4 && to == 6) return [0, 4, 1, 2][lane % 4];
		if(from == 6 && to == 4) return DIRS_6K[lane % 6];
		return lane % to;
	}

	// Receptor X position of a 6K strum (the 4K ones are left untouched).
	// 6K strums sit close together, slightly overlapping (like the Shaggy mod's 6K)
	public static inline var LANE_6K:Float = 84; // distance between strums (a strum is ~94px wide)

	public static function strumX6K(lane:Int, player:Int, middleScroll:Bool):Float
	{
		var w:Float = 160 * SCALE_6K;
		var groupW:Float = LANE_6K * 5 + w; // width of the 6 strums
		if(!middleScroll)
		{
			// centred where the old 6 x 96px row was
			var start:Float = 35 + (w * 6 - groupW) / 2;
			return start + LANE_6K * lane + (flixel.FlxG.width / 2) * player;
		}

		var start:Float = (flixel.FlxG.width - groupW) / 2;
		if(player == 1) return start + LANE_6K * lane;
		if(lane < 3) return start - 20 - w - LANE_6K * (2 - lane);
		return start + groupW + 20 + LANE_6K * (lane - 3);
	}
}
