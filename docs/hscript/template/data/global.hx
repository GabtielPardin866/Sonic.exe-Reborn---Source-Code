// Runs from boot to exit, no matter which state is open.

function new() {
	// first load (and every SHIFT + F5)
}

function preStateSwitch() {
	// FlxG.game._requestedState is the state about to open
}

function postStateSwitch() {
	// FlxG.state is the new state
}

function update(elapsed:Float) {
	if (FlxG.keys.justPressed.F7)
		FlxG.switchState(new ModState("MyCustomState", {from: "global"}));
}

function beatHit(curBeat:Int) {}

function focusLost() {}
function focusGained() {}
