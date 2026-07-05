extends Area2D

	
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		$Label.visible = true
		await get_tree().create_timer(1.5).timeout
		$Label.visible = false

func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
	
