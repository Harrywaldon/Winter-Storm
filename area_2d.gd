extends Area2D

@export var level: int = 0
@export var AnimationName: String

func _visiblity_changed():
	Gameevent.level_change.connect(check)
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
		
func _on_mouse_entered():
	$bold.visible = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	$bold.visible = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		$inspect.visible = true
		Gameevent.level += 1
		Gameevent.level_change.emit()
		if Gameevent.level == 1:
			Gameevent.hide_exits.emit()
		if AnimationName:
			$Animation.visible = true
			$Animation.play(AnimationName)
			
	
func go_back():
	$inspect.visible = false
	Gameevent.level -= 1
	Gameevent.level_change.emit()
	if Gameevent.level == 0:
			Gameevent.show_exits.emit()

			

func check():
	print("game's level:", Gameevent.level)
	if Gameevent.level == level:
		self.input_pickable = true
		return
	self.input_pickable = false
	

		


func _visibility_changed() -> void:
	pass # Replace with function body.
