class_name Lighter
extends Node3D

signal lit_changed(is_lit: bool)
signal struck

enum MovementMode { CROUCH, WALK, SPRINT, IDLE }

@export_range(0.0, 1.0) var first_strike_chance: float = 0.30
@export_range(0.0, 1.0) var second_strike_chance: float = 0.70
@export_range(0.0, 1.0) var idle_extinguish_chance: float = 0.15
@export_range(0.0, 1.0) var crouch_extinguish_chance: float = 0.35
@export_range(0.0, 1.0) var walk_extinguish_chance: float = 0.50
@export_range(0.0, 1.0) var sprint_extinguish_chance: float = 0.80
@export_range(1.0, 120.0) var initial_protection_seconds: float = 45.0
@export_range(1.0, 120.0) var check_interval_seconds: float = 10.0

@onready var _glow: OmniLight3D = $Glow
@onready var _flame: MeshInstance3D = $Flame
@onready var _spark: MeshInstance3D = $Spark
@onready var _rest_angle: float = rotation.z
@onready var _base_energy: float = _glow.light_energy

var _elapsed: float = 0.0
var _attempt: int = 0
var _striking: bool = false
var _seconds_until_check: float = 0.0

var is_lit: bool:
	get:
		return is_instance_valid(_flame) and _flame.visible

func _ready() -> void:
	set_process(false)

func toggle() -> void:
	if _striking:
		return
	if is_lit:
		_set_lit(false)
		hide()
		return
	show()
	_striking = true
	_attempt += 1
	var strike: Tween = create_tween().set_trans(Tween.TRANS_SINE)
	strike.tween_property(self, "rotation:z", _rest_angle - 0.45, 0.14)
	strike.tween_callback(_strike_wheel)
	strike.tween_property(self, "rotation:z", _rest_angle, 0.10)
	strike.tween_callback(_finish_strike)

func _strike_wheel() -> void:
	_spark.show()
	struck.emit()

func _finish_strike() -> void:
	_spark.hide()
	_striking = false
	var chance: float = first_strike_chance if _attempt == 1 else maxf(first_strike_chance, second_strike_chance)
	if _attempt >= 3 or randf() < chance or chance >= 1.0:
		_set_lit(true)

func advance_time(seconds: float, mode: MovementMode) -> void:
	if not is_lit:
		return
	_seconds_until_check -= seconds
	if _seconds_until_check <= 0.0:
		_seconds_until_check += check_interval_seconds
		var chance: float = walk_extinguish_chance
		if mode == MovementMode.IDLE:
			chance = idle_extinguish_chance
		elif mode == MovementMode.CROUCH:
			chance = crouch_extinguish_chance
		elif mode == MovementMode.SPRINT:
			chance = sprint_extinguish_chance
		if chance >= 1.0 or randf() < chance:
			_set_lit(false)

func _set_lit(lit: bool) -> void:
	_attempt = 0
	_seconds_until_check = initial_protection_seconds
	_flame.visible = lit
	_glow.visible = lit
	set_process(lit)
	lit_changed.emit(lit)

func _process(delta: float) -> void:
	_elapsed += delta
	var flicker: float = 0.08 * sin(_elapsed * 11.0) + 0.04 * sin(_elapsed * 23.7)
	_glow.light_energy = _base_energy * (1.0 + flicker)
