extends Area2D

@export var target_room: String
@export var animation_name: String
@export var locked: bool

func _ready():
	Gameevent.hide_exits.connect(hide_exit)
	Gameevent.show_exits.connect(show_exit)
	
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		Gameevent.greenhouse_target_room = 'res://Parlor.tscn'
		Gameevent.play_steps()
		await get_tree().create_timer(2.0).timeout
		get_tree().change_scene_to_file(target_room)

func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
func hide_exit():
	self.visible = false

func show_exit():
	self.visible = true
	
