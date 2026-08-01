extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Gameevent.monster_activated:
		get_parent().get_child(0).stop()
