class_name DoorInteractable
extends Interactable

const PHYSICAL_LAYER: int = 1

enum DoorState { CLOSED, OPEN, LOCKED }

signal state_changed(new_state: DoorState)
signal locked_interaction_attempted(actor: Node3D)

@export var initial_state: DoorState = DoorState.CLOSED
@export var required_flag: String = ""
@export var open_prompt_text: String = "Abrir porta"
@export var close_prompt_text: String = "Fechar porta"
@export var locked_message: String = "Porta trancada"
@export var blocked_message: String = "Afaste-se da passagem para fechar"
@export var locked_feedback_duration: float = 1.8
@export var open_angle_degrees: float = 90.0
@export var swing_duration: float = 0.25
@export_flags_3d_physics var doorway_check_mask: int = 2

@onready var _hinge: AnimatableBody3D = $Hinge
@onready var _collider: CollisionShape3D = $Hinge/CollisionShape3D

var state: DoorState = DoorState.CLOSED
var _feedback_message: String = ""
var _feedback_timer: float = 0.0
var _motion_tween: Tween = null
var _closed_collider_local_transform: Transform3D = Transform3D.IDENTITY

func _ready() -> void:
	_closed_collider_local_transform = Transform3D(Basis.IDENTITY, _hinge.position + _collider.position)
	state = initial_state
	refresh_lock_state(true)

func _physics_process(delta: float) -> void:
	if not _hinge.get_collision_layer_value(PHYSICAL_LAYER) and (_motion_tween == null or not _motion_tween.is_running()):
		if not _panel_occupied_at(_collider.global_transform):
			_hinge.set_collision_layer_value(PHYSICAL_LAYER, true)
	if _feedback_timer > 0.0:
		_feedback_timer = maxf(0.0, _feedback_timer - delta)
		if _feedback_timer <= 0.0:
			_feedback_message = ""

func refresh_lock_state(instant: bool = false) -> void:
	if required_flag.is_empty():
		if instant:
			_apply_door_angle(true)
		return
	var unlocked: bool = _is_unlock_flag_satisfied()
	if unlocked and state == DoorState.LOCKED:
		state = DoorState.CLOSED
		_feedback_timer = 0.0
		_feedback_message = ""
		_apply_door_angle(instant)
		state_changed.emit(state)
		return
	if not unlocked and state != DoorState.LOCKED:
		state = DoorState.LOCKED
		_apply_door_angle(instant)
		state_changed.emit(state)
		return
	if instant:
		_apply_door_angle(true)

func get_prompt_text(_actor: Node3D = null) -> String:
	if not interaction_enabled:
		return ""
	refresh_lock_state()
	if _feedback_timer > 0.0 and not _feedback_message.is_empty():
		return _feedback_message
	if state == DoorState.OPEN:
		if _doorway_occupied():
			return blocked_message
		return "[F] %s" % close_prompt_text
	return "[F] %s" % open_prompt_text

func interact(actor: Node3D) -> bool:
	if not can_interact(actor):
		return false
	refresh_lock_state()
	if state == DoorState.LOCKED:
		_show_feedback(locked_message)
		_play_locked_rattle()
		locked_interaction_attempted.emit(actor)
		return false
	if state == DoorState.OPEN:
		if _doorway_occupied():
			return false
		state = DoorState.CLOSED
		_feedback_timer = 0.0
		_feedback_message = ""
		_apply_door_angle(false)
		state_changed.emit(state)
		interacted.emit(actor)
		return true
	state = DoorState.OPEN
	_feedback_timer = 0.0
	_feedback_message = ""
	_apply_door_angle(false)
	state_changed.emit(state)
	interacted.emit(actor)
	return true

func is_open() -> bool:
	return state == DoorState.OPEN

func is_locked() -> bool:
	return state == DoorState.LOCKED

func unlock() -> void:
	if state != DoorState.LOCKED:
		return
	state = DoorState.CLOSED
	_feedback_timer = 0.0
	_feedback_message = ""
	state_changed.emit(state)

func lock() -> void:
	if state == DoorState.LOCKED:
		return
	state = DoorState.LOCKED
	_apply_door_angle(false)
	state_changed.emit(state)

func _is_unlock_flag_satisfied() -> bool:
	return GameState.has_flag(required_flag) and bool(GameState.flags.get(required_flag, false))

func _show_feedback(message: String) -> void:
	_feedback_message = message
	_feedback_timer = locked_feedback_duration

func _apply_door_angle(instant: bool) -> void:
	if _motion_tween != null and _motion_tween.is_valid():
		_motion_tween.kill()
	var target_rad: float = deg_to_rad(open_angle_degrees) if state == DoorState.OPEN else 0.0
	if is_equal_approx(_hinge.rotation.y, target_rad):
		return
	if not instant:
		_hinge.set_collision_layer_value(PHYSICAL_LAYER, false)
	if instant or swing_duration <= 0.0:
		_hinge.rotation.y = target_rad
		return
	_motion_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	_motion_tween.tween_property(_hinge, "rotation:y", target_rad, swing_duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

func _play_locked_rattle() -> void:
	if _motion_tween != null and _motion_tween.is_valid():
		_motion_tween.kill()
	_motion_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	_motion_tween.tween_property(_hinge, "rotation:y", deg_to_rad(2.5), 0.04)
	_motion_tween.tween_property(_hinge, "rotation:y", deg_to_rad(-1.5), 0.06)
	_motion_tween.tween_property(_hinge, "rotation:y", 0.0, 0.05)

func _doorway_occupied() -> bool:
	return _panel_occupied_at(global_transform * _closed_collider_local_transform)

func _panel_occupied_at(panel_transform: Transform3D) -> bool:
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = _collider.shape
	query.transform = panel_transform
	query.collision_mask = doorway_check_mask
	query.exclude = [_hinge.get_rid()]
	return not get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()
