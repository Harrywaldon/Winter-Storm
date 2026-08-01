extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = Color(0, 0, 0)
	await get_tree().create_timer(3).timeout
	modulate = Color(1.0, 1.0, 1.0, 1.0)
