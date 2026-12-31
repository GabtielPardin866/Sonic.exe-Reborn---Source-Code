package scripting.events;

// `draw` / `postDraw`. Cancelling `draw` skips drawing the state.
class DrawEvent extends CancellableEvent {}
