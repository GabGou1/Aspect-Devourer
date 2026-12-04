class_name MonsterStageConfig
extends Resource

@export_range(1, 3) var stage_id: int = 1
@export var patrol_speed: float = 1.5
@export var chase_speed: float = 4.0
@export var suspicion_decay: float = 1.0
@export var enabled_sensors: Array[StimulusEvent.StimulusType] = [StimulusEvent.StimulusType.VIBRATION]
