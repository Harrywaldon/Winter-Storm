extends Sprite2D


func puzzle_solved() -> void:
	texture = load("res://Drawings/OpenGrandfatherClock.svg")
	$Area2D.visible = true
	$AudioStreamPlayer.play()
	await get_tree().create_timer(3).timeout
	Gameevent.level -= 1
	$"ClockFace/Clock Hitbox".visible = false
	
