extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Gameevent.broken_parlor_scene_played:
		stop()
		return
	play()
