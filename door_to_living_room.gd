extends Area2D

@export var target_room: String
@export var animation_name: String
@export var locked: bool

signal lock_clicked

func _ready():
	Gameevent.hide_exits.connect(hide_exit)
	Gameevent.show_exits.connect(show_exit)
	
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		if Gameevent.hallway2locked:
			if Inventory.items.has("key"):
				$LockingTheDoor45443.play()
				Inventory.items.erase("key")
				Gameevent.hallway2locked = false
				Gameevent.activate_monster.emit()
				print("monster activated")
				return
			$LockingTheDoor45443.play()
			lock_clicked.emit()
			return
		Gameevent.play_steps()
		get_tree().create_timer(1.0).timeout.connect(_change_scene)

func _change_scene():
	get_tree().change_scene_to_file(target_room)
	
func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
func hide_exit():
	self.visible = false

func show_exit():
	self.visible = true
	
