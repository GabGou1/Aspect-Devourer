extends Area3D

signal prompt_changed(message: String)

@onready var _panel: StaticBody3D = $Panel
@onready var _collider: CollisionShape3D = $Panel/CollisionShape3D
var _open: bool = false

func _physics_process(_delta: float) -> void:
	var nearby: bool = has_overlapping_bodies()
	if not nearby:
		prompt_changed.emit("")
		return
	var blocked: bool = _open and _doorway_occupied()
	if Input.is_action_just_pressed("interact") and not blocked:
		_open = not _open
		_panel.position.y = 3.6 if _open else 1.2
		blocked = _open and _doorway_occupied()
	if blocked:
		prompt_changed.emit("Afaste-se da passagem para fechar")
	elif _open:
		prompt_changed.emit("[F] Fechar porta")
	else:
		prompt_changed.emit("[F] Abrir porta")

func _doorway_occupied() -> bool:
	var query: PhysicsShapeQueryParameters3D = PhysicsShapeQueryParameters3D.new()
	query.shape = _collider.shape
	query.transform = Transform3D(global_basis, to_global(Vector3.UP * 1.2))
	query.collision_mask = collision_mask
	return not get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()
