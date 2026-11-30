extends BetterButton

@export var _buttons_to_focus: Array[BetterButton]


func _on_press() -> void:
	for btn: BetterButton in _buttons_to_focus:
		if btn.is_visible_in_tree():
			btn.grab_focus()
			return
