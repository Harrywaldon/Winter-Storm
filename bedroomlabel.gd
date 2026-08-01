extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Gameevent.mystery_switch_index == 1:
		text = "That's more like it!"
		return
	text = "My light has not been working since ma and pa left."
