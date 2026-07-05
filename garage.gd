extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Gameevent.garage_switch_index == 1:
		$Switch.texture = load("res://Drawings/GarageSwitchOn.svg")
		$Switch/SwitchHitbox/bold.texture = load("res://Drawings/BoldGarageSwitchOn.svg")
