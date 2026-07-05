extends Area2D

var on: bool = false
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		if on:
			$PointLight2D.visible = false
			on = false
			$AudioStreamPlayer.play()
		else:
			$PointLight2D.visible = true
			on = true
			$AudioStreamPlayer.play()
