// data/states/<StateName>.hx is attached to that state.
// `this` is the state, so its fields and add() can be used directly.

import flixel.text.FlxText;

var label:FlxText;

function create() {
	// runs before the menu builds its own things
}

function postCreate() {
	label = new FlxText(10, FlxG.height - 30, 0, "Modded menu", 16);
	label.scrollFactor.set();
	add(label);
}

function onChangeItem(event) {
	// event.oldValue, event.value, event.change
	label.text = "Option " + event.value;
	// event.cancel(); would keep the current option
}

function onSelectItem(event) {
	// event.name, event.index
	if (event.name == "Credits") {
		event.cancel();
		FlxG.switchState(new ModState("MyCustomState"));
	}
}

function update(elapsed:Float) {}
