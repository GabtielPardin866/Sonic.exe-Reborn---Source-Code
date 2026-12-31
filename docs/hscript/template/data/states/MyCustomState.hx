// A whole new state: open it with `new ModState("MyCustomState", data)`
// or redirect another state to it in data/config/flags.ini.

import flixel.text.FlxText;

var title:FlxText;

function create() {
	var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.fromRGB(20, 0, 0));
	add(bg);

	title = new FlxText(0, 0, FlxG.width, "My custom state", 48);
	title.alignment = "center";
	title.screenCenter(FlxAxes.Y);
	add(title);

	// `data` is whatever was passed to ModState
	if (data != null && data.from != null)
		title.text += '\nopened from ${data.from}';
}

function update(elapsed:Float) {
	title.alpha = 0.75 + Math.sin(FlxG.game.ticks / 300) * 0.25;

	if (FlxG.keys.justPressed.ESCAPE)
		FlxG.switchState(new MainMenuState());
}
