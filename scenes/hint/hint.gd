extends Node2D

@onready var _interactable: Interactable = %Interactable
@onready var _hint_box: ColorRect = %HintBox


func _ready() -> void:
	_interactable.enable_hint = true
	_interactable.interacted.connect(_on_interacted)


func _physics_process(_delta: float) -> void:
	var found: bool = false
	for body: Node2D in _interactable.get_overlapping_bodies():
		if body is Pchar:
			found = true
			break
	if !found:
		_hint_box.visible = false


func _on_interacted() -> void:
	_hint_box.visible = !_hint_box.visible
