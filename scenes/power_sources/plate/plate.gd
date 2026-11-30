class_name Plate
extends PowerSource

@onready var _detection_area: Area2D = %DetectionArea
@onready var _sprite: AnimatedSprite2D = %PlateSprite
@onready var _on_sfx: AudioStreamPlayer = %OnSFX
@onready var _off_sfx: AudioStreamPlayer = %OffSFX


func _physics_process(_delta: float) -> void:
	var new_value: bool = false
	for body: Node2D in _detection_area.get_overlapping_bodies():
		if body is Pchar:
			new_value = true
			break
	if new_value != powered:
		toggle_power()
		if powered:
			_on_sfx.play()
			_off_sfx.stop()
		else:
			_on_sfx.stop()
			_off_sfx.play()
	_sprite.frame = 1 if powered else 0
