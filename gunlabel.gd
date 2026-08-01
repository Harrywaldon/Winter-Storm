extends Label


func _ready() -> void:
	if Gameevent.bedroom_scene_played:
		visible = false
# Called when the node enters the scene tree for the first time.
func _gun() -> void:
	await get_tree().create_timer(2).timeout
	visible = false
