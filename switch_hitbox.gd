extends Area2D

@export var level: int = 0
@export var AnimationName: String
var collection_complete = false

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
		if collection_complete:
			var ani_tween := create_tween()
			ani_tween.tween_property(get_parent().get_parent(), "modulate", Color(0.0, 0.0, 0.0, 1.0), 3)
			ani_tween.tween_callback(_on_ani_finish)
			return
		$Label.visible = true
		await get_tree().create_timer(1.5).timeout
		$Label.visible = false


func check():
	print(Gameevent.level)
	if Gameevent.level == level:
		self.input_pickable = true
		return
	self.input_pickable = false

func update():
	collection_complete = true
	
func _on_ani_finish():
	get_tree().change_scene_to_file("res://Ending.tscn")
		
