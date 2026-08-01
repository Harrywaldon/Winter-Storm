extends Label

func _ready() -> void:
	if Gameevent.broken_parlor_scene_played:
		visible = false
		return
	visible = false
	await get_tree().create_timer(1).timeout
	visible = true
	await get_tree().create_timer(3).timeout
	visible = false
	Gameevent.broken_parlor_scene_played = true
