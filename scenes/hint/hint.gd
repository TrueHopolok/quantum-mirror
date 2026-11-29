extends Node2D

var _shown: bool = false

@onready var _interactable: Interactable = %Interactable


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
		_shown = false


func _on_interacted() -> void:
	_shown = !_shown
