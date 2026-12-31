package scripting.events;

import flixel.FlxG;

// The player missed (`onPlayerMiss`). `note` is null when it was a key press with no note (`ghostMiss`).
// Cancel it to ignore the miss completely.
class NoteMissEvent extends CancellableEvent
{
	public var note:Note;
	public var ghostMiss:Bool;
	public var noteType:String;
	public var direction:Int;

	public var character(get, set):Character;
	public var characters:Array<Character>;
	public var animSuffix:String = '';

	// Health added (negative = lost).
	public var healthGain:Float;
	// Score added (negative = lost).
	public var score:Int = -10;
	// Misses added.
	public var misses:Int = 1;

	public var muteVocals:Bool = true;
	public var playMissSound:Bool;
	public var missSound:String = 'missnote';
	public var missVolume:Float;
	public var resetCombo:Bool = true;
	public var gfSad:Bool = true;
	public var animCancelled:Bool = false;
	public var deleteNote:Bool = true;

	public function new(note:Note, direction:Int, character:Character, healthGain:Float)
	{
		super();
		this.note = note;
		ghostMiss = note == null;
		noteType = note != null ? note.noteType : '';
		this.direction = direction;
		characters = character != null ? [character] : [];
		if (note != null) animSuffix = note.animSuffix;
		this.healthGain = healthGain;
		playMissSound = ghostMiss;
		missVolume = FlxG.random.float(0.1, 0.2);
	}

	public function preventAnim() animCancelled = true;
	public function cancelAnim() preventAnim();
	public function preventMissSound() playMissSound = false;
	public function cancelMissSound() preventMissSound();
	public function preventResetCombo() resetCombo = false;
	public function cancelResetCombo() preventResetCombo();
	public function preventVocalsMute() muteVocals = false;
	public function cancelVocalsMute() preventVocalsMute();
	public function preventDeletion() deleteNote = false;
	public function cancelDeletion() preventDeletion();

	function get_character():Character
		return characters.length > 0 ? characters[0] : null;

	function set_character(c:Character):Character
	{
		characters = c != null ? [c] : [];
		return c;
	}
}
