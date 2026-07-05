extends Area2D

signal area_clicked(area_name: String)
@export var area_name: String

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		print("exiting item")
		area_clicked.emit(area_name)
		visible = false
	
func override(area_name: String):
	visible = true
	
