extends AudioStreamPlayer


func _ready() -> void:
	($StartUpTimer as Timer).timeout.connect(play)
