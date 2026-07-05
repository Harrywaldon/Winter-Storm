extends Sprite2D

@export var hex: String


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = Color(hex)
	$"Clock Hitbox"/bold.modulate = Color(hex)
