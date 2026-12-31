package scripting.events;

// Sent to the HUD script (data/huds/*.hx) once the default HUD is built.
// Cancel it to hide the default health bar, icons, score and time bar and build your own.
class HudCreationEvent extends CancellableEvent {}
