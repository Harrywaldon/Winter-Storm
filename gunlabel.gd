extends Label


# Called when the node enters the scene tree for the first time.
func _gun() -> void:
	await get_tree().create_timer(2).timeout
	visible = false
