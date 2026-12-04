extends Node

signal interaction_prompt_changed(prompt_text: String, visible: bool)
signal hold_interaction_progress(progress: float, visible: bool)
signal document_opened(doc_data: DocumentData)
signal document_closed()
signal safe_room_entered(player_node: Node3D)
signal safe_room_exited(player_node: Node3D)
signal player_caught(monster_node: Node3D, target_node: Node3D)
signal game_restart_requested()
