extends Node2D

var is_dragging := false

func _ready():
	$Area2D.input_event.connect(_on_area_input)

func _on_area_input(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			get_parent().request_drag(self)
		else:
			get_parent().release_drag(self)

func start_drag():
	is_dragging = true

func stop_drag():
	is_dragging = false

func _process(delta):
	if is_dragging:
		var mouse_pos = get_global_mouse_position()
		rotation = (mouse_pos - global_position).angle() + Vector2.DOWN.angle()
		
func deactivate() -> void:
	print("deactivated")
	stop_drag()
	$Area2D.input_pickable = false
