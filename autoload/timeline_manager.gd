extends Node

enum Timeline { PRESENT, PAST }

signal timeline_transition_started(target: Timeline)
signal timeline_changed(new_timeline: Timeline)
signal timeline_transition_finished(new_timeline: Timeline)

var current_timeline: Timeline = Timeline.PRESENT
var is_transitioning: bool = false
var transition_id: int = 0
var _target: Timeline = Timeline.PRESENT

func _ready() -> void:
	EventBus.game_restart_requested.connect(_on_restart_requested)

func request_timeline_switch(target: Timeline) -> void:
	if is_transitioning or target == current_timeline:
		return
	transition_id += 1
	_target = target
	is_transitioning = true
	timeline_transition_started.emit(target)

func confirm_timeline_switch(request_id: int) -> void:
	if not is_transitioning or request_id != transition_id or current_timeline == _target:
		return
	current_timeline = _target
	timeline_changed.emit(current_timeline)

func finish_transition(request_id: int) -> void:
	if not is_transitioning or request_id != transition_id or current_timeline != _target:
		return
	is_transitioning = false
	timeline_transition_finished.emit(current_timeline)

func _on_restart_requested() -> void:
	transition_id += 1
	is_transitioning = false
	current_timeline = Timeline.PRESENT
	_target = Timeline.PRESENT
	GameState.reset_state()
