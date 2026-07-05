extends Area2D

@export var level: int = 0
@export var AnimationName: String

func _ready():
	Gameevent.level_change.connect(check)
		
func _on_mouse_entered():
	$bold.visible = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	$bold.visible = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		$Label.visible = true
		await get_tree().create_timer(1.5).timeout
		$Label.visible = false


func check():
	print(Gameevent.level)
	if Gameevent.level == level:
		self.input_pickable = true
		return
	self.input_pickable = false
	

		
