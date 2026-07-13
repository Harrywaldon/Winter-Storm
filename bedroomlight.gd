extends PointLight2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Gameevent.mystery_switch_index == 1:
		visible = true
		$AudioStreamPlayer.play()
		while true:
			color = Color(1, 0, 0)
			await get_tree().create_timer(0.5).timeout
			color = Color(0.384, 0.204, 1.0, 1.0)
			await get_tree().create_timer(0.5).timeout
			color = Color(0,1,0)
			await get_tree().create_timer(0.5).timeout
			color = Color(0,0,1)
			await get_tree().create_timer(0.5).timeout
			color = Color(0.282, 0.644, 0.511, 1.0)
			await get_tree().create_timer(0.5).timeout
			color = Color(0.688, 0.545, 0.141, 1.0)
			await get_tree().create_timer(0.5).timeout
			color = Color(1.0, 0.608, 1.0, 1.0)
			await get_tree().create_timer(0.5).timeout
	else:
		visible = false
