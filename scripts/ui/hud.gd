extends Control

const RETICLE_IDLE_COLOR: Color = Color(0.88, 0.92, 0.93, 0.45)
const RETICLE_ACTIVE_COLOR: Color = Color(0.96, 0.98, 0.99, 0.95)

@onready var _reticle: ColorRect = $Reticle
@onready var _prompt_label: Label = $PromptLabel
@onready var _hold_progress: ProgressBar = $HoldProgressBar

func _ready() -> void:
	_prompt_label.text = ""
	_prompt_label.visible = false
	_hold_progress.value = 0.0
	_hold_progress.visible = false
	_reticle.color = RETICLE_IDLE_COLOR
	EventBus.interaction_prompt_changed.connect(_on_interaction_prompt_changed)
	EventBus.hold_interaction_progress.connect(_on_hold_interaction_progress)

func _exit_tree() -> void:
	if EventBus.interaction_prompt_changed.is_connected(_on_interaction_prompt_changed):
		EventBus.interaction_prompt_changed.disconnect(_on_interaction_prompt_changed)
	if EventBus.hold_interaction_progress.is_connected(_on_hold_interaction_progress):
		EventBus.hold_interaction_progress.disconnect(_on_hold_interaction_progress)

func _on_interaction_prompt_changed(prompt_text: String, is_visible: bool) -> void:
	var show_prompt: bool = is_visible and not prompt_text.is_empty()
	_prompt_label.text = prompt_text if show_prompt else ""
	_prompt_label.visible = show_prompt
	_reticle.color = RETICLE_ACTIVE_COLOR if show_prompt else RETICLE_IDLE_COLOR

func _on_hold_interaction_progress(progress: float, is_visible: bool) -> void:
	_hold_progress.value = clampf(progress, 0.0, 1.0)
	_hold_progress.visible = is_visible
