extends AnimatedSprite2D


func play_scare() -> void:
	visible = true
	play()
	for i in 50:
		position += Vector2(1, 2)
		scale += Vector2(.02, .02)
		await get_tree().create_timer(.001).timeout

	
	
	
	
