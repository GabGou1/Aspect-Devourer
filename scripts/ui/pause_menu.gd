extends ColorRect

signal control_settings_changed(sensitivity_scale: float, toggle_crouch: bool)

const SETTINGS_PATH: String = "user://controls.cfg"

@onready var _resume: Button = $Center/Options/Resume
@onready var _configure: Button = $Center/Options/Configure
@onready var _settings: VBoxContainer = $Center/Settings
@onready var _sensitivity: HSlider = $Center/Settings/Sensitivity
@onready var _mode: OptionButton = $Center/Settings/CrouchMode

func _ready() -> void:
	_resume.pressed.connect(_set_paused.bind(false))
	_configure.pressed.connect(_show_settings.bind(true))
	$Center/Settings/Back.pressed.connect(_show_settings.bind(false))
	var config: ConfigFile = ConfigFile.new()
	if config.load(SETTINGS_PATH) == OK:
		var percent: Variant = config.get_value("controls", "sensitivity_percent", 100.0)
		if percent is float or percent is int:
			_sensitivity.value = float(percent)
		_mode.select(1 if config.get_value("controls", "toggle_crouch", false) == true else 0)
	_publish_settings()
	_sensitivity.value_changed.connect(_on_sensitivity_changed)
	_mode.item_selected.connect(_on_mode_selected)

func _on_sensitivity_changed(_value: float) -> void:
	_publish_settings()

func _on_mode_selected(_index: int) -> void:
	_publish_settings()

func _publish_settings() -> void:
	$Center/Settings/SensitivityLabel.text = "Sensibilidade do mouse · %d%%" % roundi(_sensitivity.value)
	control_settings_changed.emit(_sensitivity.value / 100.0, _mode.selected == 1)

func _show_settings(open: bool) -> void:
	$Center/Options.visible = not open
	_settings.visible = open
	if open:
		_sensitivity.grab_focus()
	else:
		var config: ConfigFile = ConfigFile.new()
		config.set_value("controls", "sensitivity_percent", _sensitivity.value)
		config.set_value("controls", "toggle_crouch", _mode.selected == 1)
		if config.save(SETTINGS_PATH) != OK:
			push_warning("Falha ao salvar as preferências de controle.")
		_configure.grab_focus()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		if _settings.visible:
			_show_settings(false)
		else:
			_set_paused(not get_tree().paused)

func _set_paused(value: bool) -> void:
	get_tree().paused = value
	visible = value
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if value else Input.MOUSE_MODE_CAPTURED
	if value:
		_resume.grab_focus()
