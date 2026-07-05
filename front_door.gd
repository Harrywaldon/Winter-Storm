extends Area2D

@export var level: int = 0
@export var AnimationName: String

signal area_clicked

func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	
func _on_mouse_entered():
	$bold.visible = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	$bold.visible = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		area_clicked.emit()
		$AudioStreamPlayer.play()

	

		
