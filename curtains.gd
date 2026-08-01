extends Area2D

@export var level: int = 0
@export var AnimationName: String
var open = false
func _ready():
	Gameevent.level_change.connect(check)
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
		
func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		if open:
			get_parent().texture = load("res://Drawings/Curtains.svg")
			$AudioStreamPlayer.play()
			open = false
			scale *= Vector2(2, 1)
			#get_parent().get_node("Hat").visible = false
		else:
			get_parent().texture = load("res://Drawings/CurtainsOpen.svg")
			$AudioStreamPlayer.play()
			scale *= Vector2(.5, 1)
			open = true
			#get_parent().get_node("Hat").visible = true
			
	
func go_back():
	$inspect.visible = false
	Gameevent.level -= 1
	Gameevent.level_change.emit()
	if Gameevent.level == 0:
			Gameevent.show_exits.emit()

			

func check():
	print("checking")
	if Gameevent.level == level:
		print("correct level")
		self.input_pickable = true
		return
	self.input_pickable = false
	

		
