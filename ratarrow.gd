extends Sprite2D

func _ready() -> void:
	if Gameevent.rat_played:
		visible  = true
	else:
		visible = false
# Called when the node enters the scene tree for the first time.
func make_visible():
	visible = true
