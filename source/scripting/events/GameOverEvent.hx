package scripting.events;

// The player is about to die. Cancel it to stay alive, or edit the sounds/character.
class GameOverEvent extends CancellableEvent
{
	public var x:Float;
	public var y:Float;
	public var character:Character;
	public var deathCharID:String;
	public var gameOverSong:String;
	public var lossSFX:String;
	public var retrySFX:String;

	public function new(x:Float, y:Float, character:Character)
	{
		super();
		this.x = x;
		this.y = y;
		this.character = character;
		deathCharID = GameOverSubstate.characterName;
		gameOverSong = GameOverSubstate.loopSoundName;
		lossSFX = GameOverSubstate.deathSoundName;
		retrySFX = GameOverSubstate.endSoundName;
	}
}
