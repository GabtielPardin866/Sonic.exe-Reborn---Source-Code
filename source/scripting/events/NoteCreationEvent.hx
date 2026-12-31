package scripting.events;

// A chart note was created. Change `noteSprite` to reskin it.
class NoteCreationEvent extends CancellableEvent
{
	public var note:Note;
	public var strumID:Int;
	public var noteType:String;
	public var mustHit:Bool;
	// Texture inside images/ (empty = default skin).
	public var noteSprite:String;
	public var noteScale:Float = 1;

	public function new(note:Note)
	{
		super();
		this.note = note;
		strumID = note.noteData;
		noteType = note.noteType;
		mustHit = note.mustPress;
		noteSprite = note.texture;
	}
}
