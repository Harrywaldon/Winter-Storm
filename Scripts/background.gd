extends Sprite2D

@export var AnimationName: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("loaded?")
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	if AnimationName:
		$Animation.play(AnimationName)

func hide_animation():
	$LookOutside/Animation.visible = false

	
