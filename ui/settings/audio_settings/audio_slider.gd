class_name AudioSlider
extends Slider

const TIME_TO_SAVE: float = 0.5

@export var bus_name: StringName

var _bus_idx: int
var _time_left: float = 0.0
var _active_change: bool = false

@onready var _audio_settings: AudioSettings = get_tree().get_first_node_in_group("settings_audio")


func _ready() -> void:
	_bus_idx = AudioServer.get_bus_index(bus_name)
	assert(_bus_idx >= 0, "[AudioSettings]: bus name '%s' does not exists" % bus_name)

	if _audio_settings.reset:
		value = AudioServer.get_bus_volume_linear(_bus_idx)
	else:
		value = SettingsCfg.config.get_value(
			_audio_settings.AUDIO_SECTION, bus_name, AudioServer.get_bus_volume_linear(_bus_idx)
		)
	_save_volume()

	value_changed.connect(
		func(_new_value: float) -> void:
			_time_left = TIME_TO_SAVE
			_active_change = true
			AudioServer.set_bus_volume_linear(_bus_idx, value)
	)
	drag_ended.connect(_save_volume)


func _physics_process(delta: float) -> void:
	if _active_change:
		_time_left -= delta
		if _time_left <= 0.0:
			_active_change = false
			_save_volume(true)


func _save_volume(has_changed: bool = true) -> void:
	if !has_changed:
		return
	AudioServer.set_bus_volume_linear(_bus_idx, value)
	SettingsCfg.config.set_value(_audio_settings.AUDIO_SECTION, bus_name, value)
	SettingsCfg.config.save(SettingsCfg.CFG_PATH)
