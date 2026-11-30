class_name Electricity
extends PowerUser

@onready var _area: Area2D = %DetectionArea
@onready var _collider: CollisionShape2D = %DetectionCollider
@onready var _sprite: AnimatedSprite2D = %ElectricitySprite
@onready var _sfx: AudioStreamPlayer = %ElectricitySFX


func _ready() -> void:
	super()
	_update_state(charge >= cost)
	increased_charge.connect(_update_state)
	decreased_charge.connect(_update_state)
	_sfx.pitch_scale = randf_range(0.9, 1.1)
	_sfx.finished.connect(func() -> void: _sfx.pitch_scale = randf_range(0.9, 1.1))


func _update_state(electro_current: bool) -> void:
	_collider.set_deferred(&"disabled", !electro_current)
	if electro_current:
		_sprite.play(&"default")
		_sprite.frame = randi_range(1, _sprite.sprite_frames.get_frame_count(&"default")) - 1
	else:
		_sprite.play(&"turnoff")
	if _sfx.playing != electro_current:
		_sfx.playing = electro_current


func _physics_process(_delta: float) -> void:
	for body: Node2D in _area.get_overlapping_bodies():
		var pbody: Pchar = body as Pchar
		if pbody == null or !pbody.can_process() or !_is_really_inside(pbody):
			continue

		var player: Player = pbody.get_root()
		if player.state.split:
			player.handle_observation()
		else:
			player.handle_death()
		break


func _is_really_inside(pbody: Pchar) -> bool:
	if pbody.collider.disabled || pbody.collider.shape == null:
		return false
	return pbody.collider.shape.collide(
		pbody.collider.global_transform, _collider.shape, _collider.global_transform
	)
