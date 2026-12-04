extends CharacterBody3D

const STANDING_HEIGHT: float = 1.8
const CROUCH_HEIGHT: float = 1.1
const MOUSE_SENSITIVITY: float = 0.0022

@onready var _body_shape: CollisionShape3D = $CollisionShape3D
@onready var _capsule: CapsuleShape3D = _body_shape.shape as CapsuleShape3D
@onready var _head: Node3D = $Head
@onready var _lighter: Node3D = $Head/Camera3D/Lighter

var _standing_capsule: CapsuleShape3D
var _step_phase: float = 0.0
var _mouse_sensitivity: float = MOUSE_SENSITIVITY
var _toggle_crouch: bool = false
var _crouch_latched: bool = false

func apply_control_settings(sensitivity_scale: float, toggle_crouch: bool) -> void:
	_mouse_sensitivity = MOUSE_SENSITIVITY * sensitivity_scale
	if _toggle_crouch != toggle_crouch:
		_toggle_crouch = toggle_crouch
		_crouch_latched = toggle_crouch and Input.is_action_pressed("crouch")

func _ready() -> void:
	_standing_capsule = _capsule.duplicate() as CapsuleShape3D
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion: InputEventMouseMotion = event as InputEventMouseMotion
		rotate_y(-motion.screen_relative.x * _mouse_sensitivity)
		_head.rotation.x = clampf(_head.rotation.x - motion.screen_relative.y * _mouse_sensitivity, -1.48, 1.48)
	if _toggle_crouch and event.is_action_pressed("crouch"):
		_crouch_latched = not _crouch_latched
	if event.is_action_pressed("toggle_lighter"):
		_lighter.visible = not _lighter.visible

func _physics_process(delta: float) -> void:
	var crouching: bool = _crouch_latched if _toggle_crouch else Input.is_action_pressed("crouch")
	if not crouching and _capsule.height < STANDING_HEIGHT:
		crouching = not _can_stand()
	var target_height: float = CROUCH_HEIGHT if crouching else STANDING_HEIGHT
	_capsule.height = move_toward(_capsule.height, target_height, 4.0 * delta)
	_body_shape.position.y = _capsule.height * 0.5
	var speed: float = 3.4
	if crouching:
		speed = 1.7
	elif Input.is_action_pressed("sprint"):
		speed = 5.8
	var axes: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction: Vector3 = transform.basis * Vector3(axes.x, 0.0, axes.y)
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
	var travel_speed: float = get_real_velocity().slide(Vector3.UP).length() if is_on_floor() else 0.0
	_step_phase += travel_speed * delta * 2.6
	_head.position.y = _capsule.height - 0.16 + sin(_step_phase) * minf(travel_speed, 5.0) * 0.004

func _can_stand() -> bool:
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = _standing_capsule
	query.transform = Transform3D(global_basis, global_position + Vector3.UP * (STANDING_HEIGHT * 0.5 + 0.005))
	query.exclude = [get_rid()]
	query.collision_mask = collision_mask
	return get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()
