# HScript modding (Codename Engine style)

This build of Psych Engine 0.6.3 runs `.hx` scripts with the same folder layout, callbacks and event objects as Codename Engine.
Lua scripts keep working; both can live in the same mod and even the same song.

`template/` has a working example of every file below. Copy what you need into `mods/` (or `mods/<your mod>/`).

## Folder layout

```
mods/
  data/
    global.hx                 runs all the time, from boot to exit
    globals/*.hx              more global scripts (files starting with LIB_ are skipped)
    config/flags.ini          state redirects and mod settings
    states/<State>.hx         attached to that state or substate (MainMenuState, FreeplayState, PauseSubState...)
    states/<State>/*.hx       more scripts for the same state
    states/<Name>.hx          a brand new state, opened with new ModState("<Name>")
    transitions/<name>.hx     custom screen transition
    huds/<name>.hx            custom HUD
    stages/<stage>.hx         stage script (stages/<stage>.hx also works)
    stages/<stage>.xml        codename stage, used when stages/<stage>.json doesn't exist
    characters/<char>.hx      character script, its parent is the character
    characters/<char>.xml     codename character, used when characters/<char>.json doesn't exist
    notes/<note type>.hx      loads when a chart uses that note type (custom_notetypes/*.hx too)
    events/<event>.hx         loads when a chart uses that event (custom_events/*.hx too)
    <song>/*.hx               song scripts, psych layout
  scripts/*.hx                runs in every song
  songs/*.hx                  runs in every song
  songs/<song>/
    meta.json                 created automatically when missing
    charts/<difficulty>.json  codename or psych chart
    song/Inst.ogg
    song/Voices.ogg
    events.json               events shared by every difficulty
    hud.txt                   name of the HUD script for this song
    scripts/*.hx              song scripts
    scripts/<difficulty>/*.hx only for that difficulty
```

Script files can end in `.hx`, `.hscript`, `.hsc` or `.hxs`.
The current mod folder is checked first, then global mods, then `mods/`, then `assets/`.

## Script basics

```haxe
import flixel.text.FlxText;          // any class compiled in the game
import funkin.game.PlayState;        // codename paths are redirected to the local classes

var counter = 0;                     // script variable

function create() {
	trace('created, counter is $counter and twice that is ${counter * 2}');
}
```

- String interpolation works in single quotes, like in Haxe.
- Every script gets: `FlxG`, `FlxSprite`, `FlxText`, `FlxTween`, `FlxEase`, `FlxColor`, `FlxKey`, `FlxAxes`, `BlendMode`, `Paths`, `Conductor`,
  `CoolUtil`, `ClientPrefs`, `PlayState`, `ModState`, `CustomShader`, `Json`, `Math`, `Std`, `StringTools` and more.
- `game` is the PlayState (song scripts), `state` the current state, `window` the game window.
- `importScript("data/scripts/utils")` loads another script into the same group.
- `disableScript()` stops the current script.
- `public var x` / `static var x` share values between scripts (same group / every script).
- `new CustomShader("name")` loads `shaders/name.frag` (and `.vert`); uniforms are set like fields: `shader.iTime = 1.5`.

Errors and warnings show at the top-left of the screen. `F5` reloads the current state and `SHIFT + F5` reloads the global scripts
(turn off with `ALLOW_DEV_RELOAD=false`).

## flags.ini

```ini
[StateRedirects]
MainMenuState=MyMainMenu            ; opens data/states/MyMainMenu.hx as a ModState
FreeplayState=options.OptionsState  ; an existing class name opens that class

[Flags]
DEFAULT_TRANSITION_SCRIPT=data/transitions/fade
DEFAULT_PAUSE_SCRIPT=data/scripts/pause
DEFAULT_GAMEOVER_SCRIPT=data/scripts/gameover
DEFAULT_HUD_SCRIPT=data/huds/simple
DISABLE_TRANSITIONS=false
ALLOW_DEV_RELOAD=true
SHOW_SCRIPT_ERRORS=true
SHOW_SCRIPT_TRACES=false
TITLE=My Mod
```

Other keys end up in `ModFlags.customFlags`.

## Callbacks

### Global (`data/global.hx`)

`new`, `preStateSwitch`, `postStateSwitch`, `preStateCreate(state)`, `preUpdate(elapsed)`, `update(elapsed)`, `postUpdate(elapsed)`,
`preDraw`, `postDraw`, `stepHit(step)`, `beatHit(beat)`, `focusLost`, `focusGained`, `gameResized(width, height)`, `destroy`.

### States and substates (`data/states/<Name>.hx`)

`create`, `postCreate`, `preUpdate`, `update`, `postUpdate`, `draw(event)`, `postDraw(event)`, `stepHit`, `beatHit`, `measureHit`,
`onOpenSubState(event)`, `onCloseSubState(event)`, `onStateSwitch(event)`, `onFocus`, `onFocusLost`, `onResize(event)`, `destroy`.
Substates also get `onClose(event)`.

Menus:

| State | Callbacks |
| --- | --- |
| MainMenuState | `onChangeItem(event)`, `onSelectItem(event)` |
| FreeplayState | `onChangeSelection(event)`, `onSelect(event)` |
| PauseSubState | `onChangeItem(event)`, `onSelectOption(event)` |

### Transition (`data/transitions/<name>.hx`)

`create(event)` (cancel it to draw your own and call `finish()` when done), `postCreate(event)`, `update`, `postUpdate`,
`onFinish(event)`, `onPostFinish`, `destroy`. The script's parent is the transition: `add()`, `transOut`, `newState`,
`transitionCamera`, `finish()`.

### Song scripts

| Callback | Notes |
| --- | --- |
| `create` / `postCreate` | `create` runs when the script loads, `postCreate` after everything is built |
| `onStartCountdown(event)` | cancel to hold the countdown |
| `onCountdown(event)` / `onPostCountdown(event)` | `swagCounter`, `spritePath`, `soundPath`, `volume`, `scale`, `antialiasing`, `sprite`, `sound` |
| `onSongStart` | |
| `onNoteCreation(event)` / `onPostNoteCreation(event)` | `note`, `noteType`, `noteSprite`, `noteScale`, `mustHit` |
| `onStrumCreation(event)` / `onPostStrumCreation(event)` | `strum`, `player`, `strumID`, `sprite` |
| `onNoteHit(event)`, `onPlayerHit(event)`, `onDadHit(event)`, `onPostNoteHit(event)` | `note`, `direction`, `character`, `anim`, `animSuffix`, `healthGain`, `countAsCombo`, `preventAnim()`, `preventStrumGlow()`, `preventDeletion()`, `preventVocalsUnmute()`, `preventCamZooming()` |
| `onPlayerMiss(event)` / `onPostPlayerMiss(event)` | `note` (null on a ghost miss), `ghostMiss`, `healthGain`, `score`, `misses`, `playMissSound`, `missSound`, `missVolume`, `resetCombo`, `gfSad`, `muteVocals` |
| `onCameraMove(event)` | `target` ("dad", "boyfriend", "gf"), `position` |
| `onEvent(event)` / `onPostEvent(event)` | `event.event.name`, `event.event.params`, `event.event.time` |
| `onGamePause(event)` | cancel to block the pause |
| `onGameOver(event)` / `onPostGameOver` | `x`, `y`, `deathCharID`, `gameOverSong`, `lossSFX`, `retrySFX` |
| `onSubstateOpen(event)` / `onSubstateClose(event)` | |
| `onSongEnd(event)` | cancel to stay in the song |
| `update`, `postUpdate`, `stepHit`, `beatHit`, `measureHit`, `onFocus`, `onFocusLost`, `destroy` | |

Song scripts also receive every Psych Lua callback with the same name and arguments (`onUpdatePost`, `goodNoteHit`, `opponentNoteHit`,
`noteMiss`, `onSectionHit`...). Returning `Function_Stop` works like in Lua. The exceptions are `onStartCountdown`, `onEvent`
and `onGameOver`, which get the event object described above instead of the Lua arguments.

### HUD (`data/huds/<name>.hx`)

Picked by `DEFAULT_HUD_SCRIPT`, by `songs/<song>/hud.txt`, or by `PlayState.hudScriptName` before the song starts.
`onHudCreate(event)` (cancel it to hide the default HUD) and `onPostHudCreate(event)`, plus every song callback.

### Pause and game over

Set by flags or per song (`PauseSubState.script = "..."`, `GameOverSubstate.script = "..."` in a song script's `create`).

- Pause: `create(event)` (`options`, `music`; cancel to build your own menu), `postCreate`, `update`, `postUpdate`,
  `onChangeItem(event)`, `onSelectOption(event)`, `destroy`.
- Game over: `create(event)` (cancel to skip the default animation and controls), `postCreate`, `update`, `postUpdate`, `beatHit`,
  `onRetry(event)`, `onExit(event)`, `destroy`.

## Events

Every event object has `cancel()` and `preventDefault()`. `cancel(false)` also stops the other scripts from getting the event.

## Songs in codename format

A folder in `songs/<song>/` with a `charts/` folder is a codename song:

- It shows up at the end of Freeplay with the difficulties from `meta.json` (or the chart files).
- `meta.json` is written automatically the first time if it's missing: name, display name, bpm, icon, color, difficulties, voices.
- The chart can be in codename format (`strumLines`) or psych format. Codename charts are converted when the song loads, so
  Lua scripts, note types and the chart editor work with them.
- `song/Inst.ogg` and `song/Voices.ogg` are used before `songs/<song>/Inst.ogg`.
- `events.json` next to the charts is merged into every difficulty.

Converted codename events: Camera Movement and BPM Change (into the sections), Add Camera Zoom, Play Animation,
Scroll Speed Change, Character Change, HScript Call, Camera Position, Camera Zoom, Camera Flash, Camera Bop,
Camera Modulo Change, Alt Animation Toggle. Any other event keeps its name and its params (`event.event.params`),
so `data/events/<name>.hx` scripts written for codename work.

In the chart editor, **Save CNE** (Song tab) writes the chart to `songs/<song>/charts/<difficulty>.json` in codename format.
Codename characters and stages (`.xml`) show up in the editor lists.

## Codename XML

Characters (`data/characters/<name>.xml`): `sprite`, `icon`, `color`, `holdTime`, `x`, `y`, `camx`, `camy`, `scale`, `flipX`,
`isPlayer`, `antialiasing`, `gameOverChar`, and `<anim name anim x y fps loop indices>` (indices like `0..5,8`).

Stages (`data/stages/<name>.xml`): `zoom`, `folder`, `<sprite>` / `<box>` / `<solid>` with `x`, `y`, `sprite`, `scroll`, `scrollx`,
`scrolly`, `scale`, `scalex`, `scaley`, `alpha`, `angle`, `flipX`, `flipY`, `color`, `antialiasing`, `type="beat"`, `beatInterval`,
`<anim>` children, `<high-memory>` / `<low-memory>`, and `<girlfriend>`, `<dad>`, `<boyfriend>` with `x`, `y`, `camxoffset`,
`camyoffset`. Sprites keep their place between the characters. Scripts reach them by name (`bg.visible = false`) or with
`stage.getSprite("bg")`.

## Not supported

- Custom classes declared inside scripts (`class Foo extends FlxSprite {}`).
- Opponent mode, co-op, more than one player and one opponent strum line (extra strum lines are merged into those two;
  a girlfriend strum line becomes "GF Sing" notes).
- The codename chart and character editors (the psych editors are used, with Save CNE for charts).
