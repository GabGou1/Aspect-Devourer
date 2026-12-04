extends Node

var flags: Dictionary[String, Variant] = {}
var discovered_documents: Array[String] = []
var unlocked_clues: Array[String] = []
var current_monster_stage: int = 1

func set_flag(key: String, value: Variant) -> void:
	flags[key] = value

func has_flag(key: String) -> bool:
	return flags.has(key)

func add_document(doc_id: String) -> void:
	if not doc_id.is_empty() and not discovered_documents.has(doc_id):
		discovered_documents.append(doc_id)

func reset_state() -> void:
	flags.clear()
	discovered_documents.clear()
	unlocked_clues.clear()
	current_monster_stage = 1
