class_name Interactable
extends Node3D

signal interacted(actor: Node3D)

@export var prompt_text: String = "Interagir"
@export var interaction_enabled: bool = true

func can_interact(_actor: Node3D) -> bool:
	return interaction_enabled

func get_prompt_text(_actor: Node3D = null) -> String:
	if not interaction_enabled or prompt_text.is_empty():
		return ""
	return "[F] %s" % prompt_text

func interact(actor: Node3D) -> bool:
	if not can_interact(actor):
		return false
	interacted.emit(actor)
	return true

func supports_hold_interact(_actor: Node3D = null) -> bool:
	return false

func get_hold_duration(_actor: Node3D = null) -> float:
	return 0.0

func hold_interact(_actor: Node3D) -> bool:
	return false
