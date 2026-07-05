extends Area2D

@export var takeable: bool = false
@export var item_name: String
var took: bool = false
var input_override = false

signal area_clicked(area_name: String)

func _on_mouse_entered():
	$bold.visible = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	$bold.visible = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		print("letter hitbox activated")
		area_clicked.emit(item_name)
		if takeable:
			took = true
			Inventory.add_item(item_name)
