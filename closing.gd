extends AnimatedSprite2D

func _ready() -> void:
	Gameevent.adjust_blizzard()
	modulate = Color(0.0, 0.0, 0.0, 1.0)
	play()
	$Garage.play()
	
func _on_garage_finish():
	var ani_tween := get_tree().create_tween()
	$Footsteps.play()
	ani_tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 1.0), 5)
	ani_tween.tween_callback(_on_ani_finish)
	

func _on_ani_finish():
	await get_tree().create_timer(5).timeout
	print("linda")
	var linda_tween := get_tree().create_tween().set_parallel()
	linda_tween.parallel().tween_property($Ground/Linda, "modulate:a", 1.0, 5.0)
	linda_tween.parallel().tween_property($Ground/Linda, "scale", Vector2(.3, .15), 5.0)
	linda_tween.set_parallel(false)
	linda_tween.tween_callback(_on_linda_finish)
	
func _on_linda_finish():
	$Footsteps.stop()
	var face_tween := create_tween()
	face_tween.tween_property($Face, "modulate:a", .10, 25)
	await get_tree().create_timer(9).timeout
	get_tree().change_scene_to_file('res://Credits.tscn')
	
	
