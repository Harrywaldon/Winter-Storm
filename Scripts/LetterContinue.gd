extends Node2D

@export var page2_texture: String
@export var page1_texture: String
var texture

func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		print(_shape_idx)
		if _shape_idx == 0:
			texture = load(page2_texture)
			get_parent().texture = texture
		else:
			texture = load(page1_texture)
			get_parent().texture = texture
	
