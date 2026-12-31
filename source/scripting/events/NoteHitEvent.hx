package scripting.events;

// A note was hit (`onNoteHit`, `onPlayerHit`, `onDadHit`).
// Cancel it to skip everything (health, animation, score), the note is still removed.
class NoteHitEvent extends CancellableEvent
{
	public var note:Note;
	// true for the player's notes.
	public var player:Bool;
	public var noteType:String;
	public var direction:Int;
	public var isSustainNote:Bool;

	// Who sings the note (can be swapped).
	public var character(get, set):Character;
	public var characters:Array<Character>;
	public var animSuffix:String;
	// Animation played, before the suffix.
	public var anim:String;
	public var forceAnim:Bool = true;

	// Health added to the player. Negative values hurt.
	public var healthGain:Float;
	// If false the note doesn't add to the combo, the rating popup and the score.
	public var countAsCombo:Bool = true;

	public var animCancelled:Bool = false;
	public var strumGlowCancelled:Bool = false;
	public var deleteNote:Bool = true;
	public var unmuteVocals:Bool = true;
	public var enableCamZooming:Bool = true;

	public function new(note:Note, player:Bool, character:Character, anim:String, healthGain:Float)
	{
		super();
		this.note = note;
		this.player = player;
		noteType = note.noteType;
		direction = note.noteData;
		isSustainNote = note.isSustainNote;
		characters = character != null ? [character] : [];
		this.anim = anim;
		animSuffix = note.animSuffix;
		this.healthGain = healthGain;
	}

	public function preventAnim() animCancelled = true;
	public function cancelAnim() preventAnim();
	public function preventStrumGlow() strumGlowCancelled = true;
	public function cancelStrumGlow() preventStrumGlow();
	public function preventDeletion() deleteNote = false;
	public function cancelDeletion() preventDeletion();
	public function preventVocalsUnmute() unmuteVocals = false;
	public function cancelVocalsUnmute() preventVocalsUnmute();
	public function preventCamZooming() enableCamZooming = false;
	public function cancelCamZooming() preventCamZooming();

	function get_character():Character
		return characters.length > 0 ? characters[0] : null;

	function set_character(c:Character):Character
	{
		characters = c != null ? [c] : [];
		return c;
	}
}
