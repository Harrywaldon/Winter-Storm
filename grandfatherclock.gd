extends Sprite2D


func puzzle_solved() -> void:
	texture = load("res://Drawings/OpenGrandfatherClock.svg")
	$Area2D.visible = true
	$Area2D.input_pickable = true
	$AudioStreamPlayer.play()
	Gameevent.level -= 1
	await get_tree().create_timer(3).timeout
	$"ClockFace/Clock Hitbox".input_pickable = false
	$"ClockFace/Clock Hitbox".visible = false

	
