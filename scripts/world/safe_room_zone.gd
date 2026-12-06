class_name SafeRoomZone
extends Area3D

@export var monitored_group: StringName = &"players"

var _occupants: Array[Node3D] = []

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _exit_tree() -> void:
	for actor: Node3D in _occupants.duplicate():
		if is_instance_valid(actor):
			EventBus.safe_room_exited.emit(actor)
	_occupants.clear()

func is_actor_inside(actor: Node3D) -> bool:
	return actor != null and _occupants.has(actor)

func is_actor_past_threshold(actor: Node3D) -> bool:
	if not is_actor_inside(actor):
		return false
	# A cápsula pode tocar a zona enquanto o jogador ainda está no corredor.
	var volume: CollisionShape3D = $CollisionShape3D
	var box: BoxShape3D = volume.shape as BoxShape3D
	var feet: Vector3 = volume.to_local(actor.global_position)
	return absf(feet.x) < box.size.x * 0.5 and absf(feet.z) < box.size.z * 0.5

func get_occupants() -> Array[Node3D]:
	return _occupants.duplicate()

func _on_body_entered(body: Node3D) -> void:
	if body == null or not body.is_in_group(monitored_group):
		return
	if _occupants.has(body):
		return
	_occupants.append(body)
	EventBus.safe_room_entered.emit(body)

func _on_body_exited(body: Node3D) -> void:
	if body == null or not _occupants.has(body):
		return
	_occupants.erase(body)
	EventBus.safe_room_exited.emit(body)
