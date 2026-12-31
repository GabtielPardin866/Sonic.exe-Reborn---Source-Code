package scripting.events;

class AmountEvent extends CancellableEvent
{
	public var amount:Float;

	public function new(amount:Float = 0)
	{
		super();
		this.amount = amount;
	}
}
