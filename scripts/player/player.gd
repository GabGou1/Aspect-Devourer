extends CharacterBody3D

const STANDING_HEIGHT: float = 1.65
const CROUCH_HEIGHT: float = 1.05
const EYE_HEIGHT_OFFSET: float = 0.13
const MOUSE_SENSITIVITY: float = 0.0022

@onready var _body_shape: CollisionShape3D = $CollisionShape3D
@onready var _capsule: CapsuleShape3D = _body_shape.shape as CapsuleShape3D
@onready var _head: Node3D = $Head
@onready var _interaction_ray: RayCast3D = $Head/Camera3D/InteractionRay
@onready var _lighter: Lighter = $Head/Camera3D/Lighter

var is_lit: bool:
	get:
		return is_instance_valid(_lighter) and _lighter.is_lit

var _standing_capsule: CapsuleShape3D
var _step_phase: float = 0.0
var _mouse_sensitivity: float = MOUSE_SENSITIVITY
var _toggle_crouch: bool = false
var _crouch_latched: bool = false
var _current_interactable: Interactable = null
var _last_prompt_text: String = ""
var _last_prompt_visible: bool = false
var _holding_interact: bool = false
var _hold_target: Interactable = null
var _hold_elapsed: float = 0.0
var _hold_duration: float = 0.0
var _hold_progress_visible: bool = false

func apply_control_settings(sensitivity_scale: float, toggle_crouch: bool) -> void:
	_mouse_sensitivity = MOUSE_SENSITIVITY * sensitivity_scale
	if _toggle_crouch != toggle_crouch:
		_toggle_crouch = toggle_crouch
		_crouch_latched = toggle_crouch and Input.is_action_pressed("crouch")

func get_current_interactable() -> Interactable:
	return _current_interactable

func _ready() -> void:
	_standing_capsule = _capsule.duplicate() as CapsuleShape3D
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _exit_tree() -> void:
	if _last_prompt_visible or not _last_prompt_text.is_empty():
		_emit_prompt_if_changed("", false)
	if _hold_progress_visible:
		_clear_hold_interaction()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_echo():
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion: InputEventMouseMotion = event as InputEventMouseMotion
		rotate_y(-motion.screen_relative.x * _mouse_sensitivity)
		_head.rotation.x = clampf(_head.rotation.x - motion.screen_relative.y * _mouse_sensitivity, -1.48, 1.48)
	if _toggle_crouch and event.is_action_pressed("crouch"):
		_crouch_latched = not _crouch_latched
	if event.is_action_pressed("toggle_lighter"):
		_lighter.toggle()
	if event.is_action_pressed("interact"):
		_begin_interact()

func _physics_process(delta: float) -> void:
	var crouching: bool = _crouch_latched if _toggle_crouch else Input.is_action_pressed("crouch")
	if not crouching and _capsule.height < STANDING_HEIGHT:
		crouching = not _can_stand()
	var target_height: float = CROUCH_HEIGHT if crouching else STANDING_HEIGHT
	_capsule.height = move_toward(_capsule.height, target_height, 4.0 * delta)
	_body_shape.position.y = _capsule.height * 0.5
	var speed: float = 3.4
	var mode: Lighter.MovementMode = Lighter.MovementMode.WALK
	if crouching:
		speed = 1.7
		mode = Lighter.MovementMode.CROUCH
	elif Input.is_action_pressed("sprint"):
		speed = 5.8
		mode = Lighter.MovementMode.SPRINT
	var axes: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction: Vector3 = transform.basis * Vector3(axes.x, 0.0, axes.y)
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
	var travel_speed: float = get_real_velocity().slide(Vector3.UP).length() if is_on_floor() else 0.0
	if travel_speed <= 0.05 or axes.is_zero_approx():
		mode = Lighter.MovementMode.IDLE
	_lighter.advance_time(delta, mode)
	_step_phase += travel_speed * delta * 2.6
	_head.position.y = _capsule.height - EYE_HEIGHT_OFFSET + sin(_step_phase) * minf(travel_speed, 5.0) * 0.004
	_update_interaction_target()
	_update_hold_interaction(delta)

func _begin_interact() -> void:
	_update_interaction_target()
	if _current_interactable == null or not _current_interactable.can_interact(self):
		return
	if _current_interactable.supports_hold_interact(self):
		_holding_interact = true
		_hold_target = _current_interactable
		_hold_elapsed = 0.0
		_hold_duration = maxf(0.1, _hold_target.get_hold_duration(self))
		return
	_try_interact()

func _update_hold_interaction(delta: float) -> void:
	if not _holding_interact:
		return
	if not is_instance_valid(_hold_target) or _current_interactable != _hold_target or not _hold_target.supports_hold_interact(self):
		_clear_hold_interaction()
		return
	if not Input.is_action_pressed("interact"):
		var tap_target: Interactable = _hold_target
		_clear_hold_interaction()
		tap_target.interact(self)
		_refresh_prompt_for_current_target()
		return
	_hold_elapsed += delta
	var progress: float = clampf(_hold_elapsed / _hold_duration, 0.0, 1.0)
	_hold_progress_visible = true
	EventBus.hold_interaction_progress.emit(progress, true)
	if _hold_elapsed >= _hold_duration:
		var hold_target: Interactable = _hold_target
		_clear_hold_interaction()
		hold_target.hold_interact(self)
		_refresh_prompt_for_current_target()

func _clear_hold_interaction() -> void:
	_holding_interact = false
	_hold_target = null
	_hold_elapsed = 0.0
	_hold_duration = 0.0
	if _hold_progress_visible:
		_hold_progress_visible = false
		EventBus.hold_interaction_progress.emit(0.0, false)

func _try_interact() -> void:
	_update_interaction_target()
	if _current_interactable != null and _current_interactable.can_interact(self):
		_current_interactable.interact(self)
		_refresh_prompt_for_current_target()

func _update_interaction_target() -> void:
	_interaction_ray.force_raycast_update()
	if _interaction_ray.is_colliding():
		_current_interactable = _find_interactable(_interaction_ray.get_collider())
	else:
		_current_interactable = null
	_refresh_prompt_for_current_target()

func _refresh_prompt_for_current_target() -> void:
	var prompt_text: String = ""
	var prompt_visible: bool = false
	if _current_interactable != null and _current_interactable.can_interact(self):
		prompt_text = _current_interactable.get_prompt_text(self)
		prompt_visible = not prompt_text.is_empty()
	_emit_prompt_if_changed(prompt_text, prompt_visible)

func _emit_prompt_if_changed(prompt_text: String, prompt_visible: bool) -> void:
	if prompt_text == _last_prompt_text and prompt_visible == _last_prompt_visible:
		return
	_last_prompt_text = prompt_text
	_last_prompt_visible = prompt_visible
	EventBus.interaction_prompt_changed.emit(prompt_text, prompt_visible)

func _find_interactable(collider: Object) -> Interactable:
	var node: Node = collider as Node
	while node != null:
		if node is Interactable:
			return node as Interactable
		node = node.get_parent()
	return null

func _can_stand() -> bool:
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = _standing_capsule
	query.transform = Transform3D(global_basis, global_position + Vector3.UP * (STANDING_HEIGHT * 0.5 + 0.005))
	query.exclude = [get_rid()]
	query.collision_mask = collision_mask
	return get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()
