extends Area2D

var textures = ["res://Drawings/SwitchRight.svg", "res://Drawings/SwitchLeft.svg"]

func _ready():
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	$atticswitch.texture = load(textures[Gameevent.attic_switch_index])
	$garageswitch.texture = load(textures[Gameevent.garage_switch_index])
	$mysteryswitch.texture = load(textures[Gameevent.mystery_switch_index])
		
func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		if _shape_idx == 0:
			$switchsound.play()
			Gameevent.attic_switch_index = 1 - Gameevent.attic_switch_index
			$atticswitch.texture = load(textures[Gameevent.attic_switch_index])
			
		elif _shape_idx == 1:
			$switchsound.play()
			Gameevent.garage_switch_index = 1 - Gameevent.garage_switch_index
			$garageswitch.texture = load(textures[Gameevent.garage_switch_index])
		
		elif _shape_idx == 2:
			$switchsound.play()
			Gameevent.mystery_switch_index = 1 - Gameevent.mystery_switch_index
			$mysteryswitch.texture = load(textures[Gameevent.mystery_switch_index])
			

	

		
