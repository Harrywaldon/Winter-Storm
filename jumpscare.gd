extends AnimatedSprite2D


func play_scare() -> void:
	visible = true
	play()
	for i in 50:
		position += Vector2(2, 13)
		scale += Vector2(.07, .07)
		await get_tree().create_timer(.02).timeout
	get_tree().change_scene_to_file("res://GameOver.tscn")

	
	
	
	
