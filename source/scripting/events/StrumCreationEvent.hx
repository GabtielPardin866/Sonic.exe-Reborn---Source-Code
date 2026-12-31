package scripting.events;

// A strum (receptor) was created. Change `sprite` to reskin it.
class StrumCreationEvent extends CancellableEvent
{
	public var strum:StrumNote;
	// 0 = opponent, 1 = player.
	public var player:Int;
	public var strumID:Int;
	public var sprite:String;

	public function new(strum:StrumNote, player:Int, strumID:Int, sprite:String)
	{
		super();
		this.strum = strum;
		this.player = player;
		this.strumID = strumID;
		this.sprite = sprite;
	}
}
