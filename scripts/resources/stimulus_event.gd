class_name StimulusEvent
extends Resource

enum StimulusType { VIBRATION, SOUND, VISION }

@export var type: StimulusType = StimulusType.VIBRATION
@export var origin: Vector3 = Vector3.ZERO
@export var radius: float = 0.0
@export var intensity: float = 0.0
var source: Node3D
