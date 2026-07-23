extends Area2D

var area1: int = 0
var area5: int = 0
var area7: int = 0
var area8: int = 0

signal solved
var deactivate = false

func _on_area_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:

	if area.name == "Answer":
		print("entered")
		if area_shape_index == 0:
			area1 += 1
		elif area_shape_index == 1:
			area5 += 1
		elif area_shape_index == 2:
			area7 += 1
		else:
			area8 += 1	
		if area1 == 1 and area5 == 1 and area7 == 1 and area8 == 1:
			solved.emit()
	
func _on_area_exited(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area.name == "Answer":
		if area_shape_index == 0:
			area1 -= 1
		elif area_shape_index == 1:
			area5 -= 1
		elif area_shape_index == 2:
			area7 -= 1
		else:
			area8 -= 1
