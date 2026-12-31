// Pick it with DEFAULT_HUD_SCRIPT in flags.ini, a songs/<song>/hud.txt file with the name inside,
// or PlayState.hudScriptName = "simple" before the song starts.

import flixel.text.FlxText;

var info:FlxText;

function onHudCreate(event) {
	event.cancel(); // hides the default health bar, icons, score and time bar
}

function onPostHudCreate(event) {
	info = new FlxText(0, FlxG.height - 40, FlxG.width, "", 24);
	info.alignment = "center";
	info.cameras = [game.camHUD];
	add(info);
}

function postUpdate(elapsed:Float) {
	info.text = 'Score: ${game.songScore}  Misses: ${game.songMisses}  Health: ${Math.round(game.health * 50)}%';
}
