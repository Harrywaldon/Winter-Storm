extends Area2D

@export var target_room: String
@export var animation_name: String
@export var locked: bool

var steps_sound = preload('res://Audio/steps.mp3')
var steps_player = AudioStreamPlayer.new()


func _ready():
	Gameevent.hide_exits.connect(hide_exit)
	Gameevent.show_exits.connect(show_exit)
	
func _input_event(viewport, event, shape_idx):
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
			get_tree().create_timer(1.0).timeout.connect(_change_scene)
			return
			
		elif animation_name:
			$animation.visible = true
			$animation.play(animation_name)

func _change_scene():
	var packed := ResourceLoader.load(target_room)
	get_tree().change_scene_to_packed(packed)

func _on_mouse_entered():
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_mouse_exited():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
func hide_exit():
	self.visible = false

func show_exit():
	self.visible = true
	
