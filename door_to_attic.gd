extends Area2D

@export var target_room: String
@export var animation_name: String
@export var locked: bool

func _ready():
	Gameevent.hide_exits.connect(hide_exit)
	Gameevent.show_exits.connect(show_exit)
	
func _input_event(viewport, event, shape_idx):
	if Gameevent.attic_switch_index == 1:
		target_room = "res://ScaryAttic.tscn"
	if event is InputEventMouseButton and event.pressed:
		if locked:
			if Inventory.items.has("key"):
				$LockingTheDoor45443.play()
				Inventory.items.erase("key")
				locked = false
			return
		
		if target_room:
			if target_room == 'res://LivingRoom.tscn':
				Gameevent.activate_monster.emit()
			Gameevent.play_steps()
			await get_tree().create_timer(2.0).timeout
			get_tree().change_scene_to_file(target_room)
			return
			
		elif animation_name:
			print('playing animation from change scene script')
			$animation.visible = true
			$animation.play(animation_name)

func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
func hide_exit():
	self.visible = false

func show_exit():
	self.visible = true
	
