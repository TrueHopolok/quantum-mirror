extends Control

const CONTROLS_SECTION: String = "CONTROLS"
const USE_ADVANCE_FIELD: String = "use_advance"

const ACTONS: Array[StringName] = [
	&"move_right",
	&"move_left",
	&"move_jump",
	&"show_clock",
	&"interact",
	&"quantum_z",
	&"quantum_x",
	&"quantum_h",
	&"quantum_inverse",
]

const SCHEMES: Dictionary[bool, StringName] = {
	false: &"classic_",
	true: &"advance_",
}

var _selected_advance: bool = false

@onready var _classic_scheme_button: BetterButton = %ClassicScheme
@onready var _advanced_scheme_button: BetterButton = %AdvancedScheme


func _ready() -> void:
	SettingsCfg.config.erase_section_key(CONTROLS_SECTION, USE_ADVANCE_FIELD)
	visibility_changed.connect(_on_visibility_changed)
	_classic_scheme_button.pressed.connect(_change_scheme.bind(false))
	_advanced_scheme_button.pressed.connect(_change_scheme.bind(true))
	var saved_advance: Variant = SettingsCfg.config.get_value(
		CONTROLS_SECTION, USE_ADVANCE_FIELD, null
	)
	if saved_advance != null:
		@warning_ignore("unsafe_call_argument")
		_change_scheme(saved_advance)
	else:
		show()


func _on_visibility_changed() -> void:
	if !visible:
		return
	if _selected_advance:
		_advanced_scheme_button.grab_focus()
	else:
		_classic_scheme_button.grab_focus()


func _change_scheme(use_advance: bool) -> void:
	var prefix: StringName = SCHEMES[use_advance]
	for action: StringName in ACTONS:
		InputMap.action_erase_events(action)
		for event: InputEvent in InputMap.action_get_events(prefix + action):
			InputMap.action_add_event(action, event)
	_selected_advance = use_advance
	SettingsCfg.config.set_value(CONTROLS_SECTION, USE_ADVANCE_FIELD, use_advance)
	SettingsCfg.config.save(SettingsCfg.CFG_PATH)
	hide()
