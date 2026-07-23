extends Button

@export var scene: String
var was_pressed: bool = false

func button_pressed() -> void:
	was_pressed = true
	await get_tree().create_timer(5).timeout
	get_tree().change_scene_to_file(scene)
	print("chaning scene")

func _process(delta: float) -> void:
	if was_pressed:
		var tween := create_tween()
		# Fades the modulate alpha to black over the specified duration
		tween.tween_property(get_parent(), "modulate", Color.BLACK, 2)
	
