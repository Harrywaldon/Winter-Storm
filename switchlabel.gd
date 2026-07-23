extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Gameevent.garage_switch_index == 0:
		text = "Seems to be off.."
	
	elif not Gameevent.gloves_taken:
		text = "I need my gloves first.."
		
	elif not Gameevent.coat_taken:
		text = "I don't have a coat.."
	
	elif not Gameevent.pants_taken:
		text = "I don't have my snow pants on.."
	
	elif not Gameevent.boots_taken:
		text = "I am without my trusty boots.."
	
	elif not Gameevent.hat_taken:
		text = "I am not wearing my beanie.."
	
	else:
		var ani_tween := create_tween()
		ani_tween.tween_property(self, "modulate", Color(0.0, 0.0, 0.0, 1.0), 5)
		get_tree().change_scene_to_file("res://Ending.tscn")
		
