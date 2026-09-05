extends Area2D

@export var animation_name: String
@export var locked: bool
var steps_sound = preload('res://Audio/steps.mp3')
var steps_player = AudioStreamPlayer.new()

func _ready():
	Gameevent.hide_exits.connect(hide_exit)
	Gameevent.show_exits.connect(show_exit)
	
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		Gameevent.play_steps()
		get_tree().create_timer(1.0).timeout.connect(_change_scene)

func _change_scene():
	get_tree().change_scene_to_file(Gameevent.parlor_path)

func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
func hide_exit():
	self.visible = false

func show_exit():
	self.visible = true
	
