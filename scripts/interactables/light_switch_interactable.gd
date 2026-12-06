class_name LightSwitchInteractable
extends Interactable

signal toggled(light_is_on: bool)

@export var target_light_path: NodePath
@export var additional_light_paths: Array[NodePath] = []
@export var fixture_mesh_path: NodePath
@export var additional_fixture_paths: Array[NodePath] = []
@export var rocker_node_path: NodePath = NodePath("Rocker")
@export var is_on: bool = true
@export var turn_off_prompt_text: String = "Apagar luz"
@export var turn_on_prompt_text: String = "Acender luz"
@export var rocker_angle_degrees: float = 14.0

var _target_lights: Array[Light3D] = []
var _fixture_materials: Array[StandardMaterial3D] = []
var _rocker_node: Node3D = null

func _ready() -> void:
	_register_light_path(target_light_path)
	for extra_light_path: NodePath in additional_light_paths:
		_register_light_path(extra_light_path)
	_register_fixture_path(fixture_mesh_path)
	for extra_fixture_path: NodePath in additional_fixture_paths:
		_register_fixture_path(extra_fixture_path)
	if not rocker_node_path.is_empty():
		_rocker_node = get_node_or_null(rocker_node_path) as Node3D
	_apply_state()

func get_prompt_text(_actor: Node3D = null) -> String:
	if not interaction_enabled:
		return ""
	var action_text: String = turn_off_prompt_text if is_on else turn_on_prompt_text
	return "[F] %s" % action_text

func interact(actor: Node3D) -> bool:
	if not can_interact(actor):
		return false
	set_light_state(not is_on)
	interacted.emit(actor)
	return true

func set_light_state(enabled: bool) -> void:
	if is_on == enabled:
		_apply_state()
		return
	is_on = enabled
	_apply_state()
	toggled.emit(is_on)

func _register_light_path(path: NodePath) -> void:
	if path.is_empty():
		return
	var light_node: Light3D = get_node_or_null(path) as Light3D
	if light_node != null and not _target_lights.has(light_node):
		_target_lights.append(light_node)

func _register_fixture_path(path: NodePath) -> void:
	if path.is_empty():
		return
	var fixture_mesh: MeshInstance3D = get_node_or_null(path) as MeshInstance3D
	if fixture_mesh == null:
		return
	var base_material: Material = fixture_mesh.get_active_material(0)
	if base_material is StandardMaterial3D:
		var local_mat: StandardMaterial3D = base_material.duplicate() as StandardMaterial3D
		fixture_mesh.set_surface_override_material(0, local_mat)
		_fixture_materials.append(local_mat)

func _apply_state() -> void:
	for light_node: Light3D in _target_lights:
		if is_instance_valid(light_node):
			light_node.visible = is_on
	for fixture_material: StandardMaterial3D in _fixture_materials:
		fixture_material.emission_enabled = is_on
		fixture_material.albedo_color = Color(0.96, 0.95, 0.9, 1.0) if is_on else Color(0.68, 0.69, 0.67, 1.0)
	if _rocker_node != null:
		var tilt: float = -rocker_angle_degrees if is_on else rocker_angle_degrees
		_rocker_node.rotation_degrees.x = tilt
