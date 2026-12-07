extends MeshInstance3D

@onready var _reflection: SubViewport = $Reflection
@onready var _camera: Camera3D = $Reflection/Camera3D

func _ready() -> void:
	var surface: StandardMaterial3D = StandardMaterial3D.new()
	surface.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	surface.albedo_texture = _reflection.get_texture()
	surface.uv1_scale = Vector3(-1, 1, 1)
	surface.uv1_offset = Vector3(1, 0, 0)
	material_override = surface

func _process(_delta: float) -> void:
	var viewer: Camera3D = get_viewport().get_camera_3d()
	if not viewer or not is_visible_in_tree():
		_reflection.render_target_update_mode = SubViewport.UPDATE_DISABLED
		return
	var eye: Vector3 = to_local(viewer.get_camera_transform().origin)
	if eye.z <= 0.015 or eye.length_squared() > 16.0:
		_reflection.render_target_update_mode = SubViewport.UPDATE_DISABLED
		return
	# The glass is the near plane of the virtual camera behind the wall.
	_camera.global_transform = Transform3D(global_basis.rotated(global_basis.y, PI), to_global(Vector3(eye.x, eye.y, -eye.z)))
	var glass: QuadMesh = mesh as QuadMesh
	_camera.set_frustum(glass.size.y, Vector2(eye.x, -eye.y), eye.z, eye.z + 32.0)
	_reflection.render_target_update_mode = SubViewport.UPDATE_WHEN_VISIBLE
