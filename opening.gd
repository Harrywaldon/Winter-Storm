extends AnimatedSprite2D



func _ready() -> void:
	var ani_tween := create_tween()
	ani_tween.tween_property(self, "modulate", Color(0.198, 0.198, 0.198, 1.0), 5)
	play()

	
