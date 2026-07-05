# Attach this script to your tracking Area2D node
extends Area2D

signal completed
var area1: int = 0
var area5: int = 0
var area7: int = 0
var area8: int = 0

func _on_body_shape_entered(_body_rid: RID, _body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print("area entered")
	if body_shape_index == 0:
		area1 += 1
	elif body_shape_index == 1:
		area5 += 1
	elif body_shape_index == 2:
		area7 += 1
	else:
		area8 += 1
	
	if area1 == 1 and area5 == 1 and area7 == 1 and area8 == 1:
		print("completed")
		completed.emit()
		

func _on_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	print("area exited")
	if body_shape_index == 0:
		area1 -= 1
	elif body_shape_index == 1:
		area5 -= 1
	elif body_shape_index == 2:
		area7 -= 1
	else:
		area8 -= 1

	

	
