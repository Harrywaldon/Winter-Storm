extends Label


func button_pressed() -> void:
	print("button pressed")
	var ani_tween := create_tween()
	ani_tween.tween_property(self, "modulate", Color(0.0, 0.0, 0.0, 1.0), 5)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _ready() -> void:
	var label_tween := create_tween()
	label_tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 1.0), 10)
