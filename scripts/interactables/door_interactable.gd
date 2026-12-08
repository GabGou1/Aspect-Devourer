class_name DoorInteractable
extends Interactable

const PHYSICAL_LAYER: int = 1

enum DoorState { CLOSED, OPEN, LOCKED }

signal state_changed(new_state: DoorState)
signal manual_lock_changed(is_locked: bool)
signal locked_interaction_attempted(actor: Node3D)

@export var initial_state: DoorState = DoorState.CLOSED
@export var required_flag: String = ""
@export var can_manual_lock: bool = false
@export var manual_lock_zone: SafeRoomZone
@export var lock_hold_duration: float = 0.65
@export var open_prompt_text: String = "Abrir porta"
@export var close_prompt_text: String = "Fechar porta"
@export var lock_prompt_text: String = "Trancar"
@export var unlock_prompt_text: String = "Destrancar porta"
@export var locked_message: String = "Porta trancada"
@export var manual_locked_message: String = "Porta trancada (Segure [F] para destrancar)"
@export var locked_feedback_duration: float = 1.6
@export var open_angle_degrees: float = 90.0
@export var hinge_path: NodePath = ^"Hinge"
@export var secondary_hinge_path: NodePath = NodePath("")
@export var secondary_open_angle_degrees: float = -90.0
@export var swing_duration: float = 0.25
@export_flags_3d_physics var doorway_check_mask: int = 2
@export var bolt_node_path: NodePath = NodePath("")

@onready var _hinge: AnimatableBody3D = get_node(hinge_path) as AnimatableBody3D
@onready var _collider: CollisionShape3D = _hinge.get_node("CollisionShape3D") as CollisionShape3D

var state: DoorState = DoorState.CLOSED
var _manually_locked: bool = false
var _feedback_message: String = ""
var _feedback_timer: float = 0.0
var _motion_tween: Tween = null
var _bolt_node: Node3D = null
var _bolt_tween: Tween
var _secondary_hinge: AnimatableBody3D = null
var _secondary_collider: CollisionShape3D = null

func _ready() -> void:
	if not bolt_node_path.is_empty():
		_bolt_node = get_node_or_null(bolt_node_path) as Node3D
	if not secondary_hinge_path.is_empty():
		_secondary_hinge = get_node_or_null(secondary_hinge_path) as AnimatableBody3D
		if _secondary_hinge != null:
			_secondary_collider = _secondary_hinge.get_node_or_null("CollisionShape3D") as CollisionShape3D
	state = initial_state
	_manually_locked = can_manual_lock and required_flag.is_empty() and state == DoorState.LOCKED
	refresh_lock_state(true)
	_update_bolt_visual(true)

func _physics_process(delta: float) -> void:
	if not _hinge.get_collision_layer_value(PHYSICAL_LAYER) and (_motion_tween == null or not _motion_tween.is_running()):
		if not _panel_occupied_at(_collider.global_transform, _hinge, _collider):
			_hinge.set_collision_layer_value(PHYSICAL_LAYER, true)
	if _secondary_hinge != null and _secondary_collider != null:
		if not _secondary_hinge.get_collision_layer_value(PHYSICAL_LAYER) and (_motion_tween == null or not _motion_tween.is_running()):
			if not _panel_occupied_at(_secondary_collider.global_transform, _secondary_hinge, _secondary_collider):
				_secondary_hinge.set_collision_layer_value(PHYSICAL_LAYER, true)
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
	if unlocked and state == DoorState.LOCKED and not _manually_locked:
		state = DoorState.CLOSED
		_feedback_timer = 0.0
		_feedback_message = ""
		_apply_door_angle(instant)
		state_changed.emit(state)
		return
	if not unlocked and state != DoorState.LOCKED:
		state = DoorState.LOCKED
		_manually_locked = false
		_apply_door_angle(instant)
		state_changed.emit(state)
		return
	if instant:
		_apply_door_angle(true)

func get_prompt_text(actor: Node3D = null) -> String:
	if not interaction_enabled:
		return ""
	refresh_lock_state()
	if is_manually_locked() and not supports_hold_interact(actor):
		return locked_message
	if _feedback_timer > 0.0 and not _feedback_message.is_empty():
		return _feedback_message
	if state == DoorState.LOCKED:
		if _manually_locked and can_manual_lock:
			return "Segurar [F] %s" % unlock_prompt_text
		return "[F] %s" % open_prompt_text
	if state == DoorState.OPEN:
		if supports_hold_interact(actor):
			return "[F] %s  |  Segurar [F] %s" % [close_prompt_text, lock_prompt_text]
		return "[F] %s" % close_prompt_text
	if supports_hold_interact(actor):
		return "[F] %s  |  Segurar [F] %s" % [open_prompt_text, lock_prompt_text]
	return "[F] %s" % open_prompt_text

func supports_hold_interact(actor: Node3D = null) -> bool:
	if not can_interact(actor) or not can_manual_lock:
		return false
	if manual_lock_zone != null and not manual_lock_zone.is_actor_past_threshold(actor):
		return false
	if not required_flag.is_empty() and not _is_unlock_flag_satisfied():
		return false
	return true

func get_hold_duration(_actor: Node3D = null) -> float:
	return lock_hold_duration

func hold_interact(actor: Node3D) -> bool:
	if not supports_hold_interact(actor):
		return false
	refresh_lock_state()
	if state == DoorState.LOCKED and _manually_locked:
		_manually_locked = false
		state = DoorState.CLOSED
		_feedback_timer = 0.0
		_feedback_message = ""
		_update_bolt_visual()
		state_changed.emit(state)
		manual_lock_changed.emit(false)
		interacted.emit(actor)
		return true
	_manually_locked = true
	state = DoorState.LOCKED
	_apply_door_angle(false)
	_update_bolt_visual()
	_show_feedback(locked_message)
	state_changed.emit(state)
	manual_lock_changed.emit(true)
	interacted.emit(actor)
	return true

func interact(actor: Node3D) -> bool:
	if not can_interact(actor):
		return false
	refresh_lock_state()
	if state == DoorState.LOCKED:
		_show_feedback(manual_locked_message if _manually_locked and supports_hold_interact(actor) else locked_message)
		_play_locked_rattle()
		locked_interaction_attempted.emit(actor)
		return false
	if state == DoorState.OPEN:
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

func is_manually_locked() -> bool:
	return _manually_locked and state == DoorState.LOCKED

func unlock() -> void:
	if state != DoorState.LOCKED:
		return
	var was_manual: bool = _manually_locked
	_manually_locked = false
	state = DoorState.CLOSED
	_feedback_timer = 0.0
	_feedback_message = ""
	_update_bolt_visual()
	state_changed.emit(state)
	if was_manual:
		manual_lock_changed.emit(false)

func lock() -> void:
	if state == DoorState.LOCKED:
		return
	state = DoorState.LOCKED
	_apply_door_angle(false)
	_update_bolt_visual()
	state_changed.emit(state)

func _is_unlock_flag_satisfied() -> bool:
	return GameState.has_flag(required_flag) and bool(GameState.flags.get(required_flag, false))

func _show_feedback(message: String) -> void:
	_feedback_message = message
	_feedback_timer = locked_feedback_duration

func _update_bolt_visual(instant: bool = false) -> void:
	if _bolt_node == null:
		return
	if _bolt_tween != null:
		_bolt_tween.kill()
	var angle: float = PI * 0.5 if is_manually_locked() else 0.0
	if instant:
		_bolt_node.rotation.z = angle
		return
	_bolt_tween = create_tween()
	_bolt_tween.tween_property(_bolt_node, "rotation:z", angle, 0.18).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func _apply_door_angle(instant: bool) -> void:
	if _motion_tween != null and _motion_tween.is_valid():
		_motion_tween.kill()
	var target_rad: float = deg_to_rad(open_angle_degrees) if state == DoorState.OPEN else 0.0
	var secondary_target_rad: float = deg_to_rad(secondary_open_angle_degrees) if state == DoorState.OPEN else 0.0
	var primary_done: bool = is_equal_approx(_hinge.rotation.y, target_rad)
	var secondary_done: bool = _secondary_hinge == null or is_equal_approx(_secondary_hinge.rotation.y, secondary_target_rad)
	if primary_done and secondary_done:
		return
	if not instant:
		if not primary_done:
			_hinge.set_collision_layer_value(PHYSICAL_LAYER, false)
		if _secondary_hinge != null and not secondary_done:
			_secondary_hinge.set_collision_layer_value(PHYSICAL_LAYER, false)
	if instant or swing_duration <= 0.0:
		_hinge.rotation.y = target_rad
		if _secondary_hinge != null:
			_secondary_hinge.rotation.y = secondary_target_rad
		return
	_motion_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	_motion_tween.set_parallel(true)
	if not primary_done:
		_motion_tween.tween_property(_hinge, "rotation:y", target_rad, swing_duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	if _secondary_hinge != null and not secondary_done:
		_motion_tween.tween_property(_secondary_hinge, "rotation:y", secondary_target_rad, swing_duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

func _play_locked_rattle() -> void:
	if _motion_tween != null and _motion_tween.is_valid():
		_motion_tween.kill()
	_motion_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	_motion_tween.tween_property(_hinge, "rotation:y", deg_to_rad(2.5), 0.04)
	if _secondary_hinge != null:
		_motion_tween.parallel().tween_property(_secondary_hinge, "rotation:y", deg_to_rad(-2.5), 0.04)
	_motion_tween.tween_property(_hinge, "rotation:y", deg_to_rad(-1.5), 0.06)
	if _secondary_hinge != null:
		_motion_tween.parallel().tween_property(_secondary_hinge, "rotation:y", deg_to_rad(1.5), 0.06)
	_motion_tween.tween_property(_hinge, "rotation:y", 0.0, 0.05)
	if _secondary_hinge != null:
		_motion_tween.parallel().tween_property(_secondary_hinge, "rotation:y", 0.0, 0.05)

func _panel_occupied_at(panel_transform: Transform3D, hinge_body: AnimatableBody3D = null, shape_node: CollisionShape3D = null) -> bool:
	var target_hinge: AnimatableBody3D = hinge_body if hinge_body != null else _hinge
	var target_collider: CollisionShape3D = shape_node if shape_node != null else _collider
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = target_collider.shape
	query.transform = panel_transform
	query.collision_mask = doorway_check_mask
	var excluded: Array[RID] = [target_hinge.get_rid()]
	if _hinge != null and _hinge != target_hinge:
		excluded.append(_hinge.get_rid())
	if _secondary_hinge != null and _secondary_hinge != target_hinge:
		excluded.append(_secondary_hinge.get_rid())
	query.exclude = excluded
	return not get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()
