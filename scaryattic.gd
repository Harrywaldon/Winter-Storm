extends Sprite2D

signal play_scare

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$flourescent.play()
	await get_tree().create_timer(2.0).timeout
	$flourescent.stop()
	Gameevent.sound_player.stop()
	$bulbbreak.play()
	$PointLight2D.visible = false
	$LightBulb.visible = false
	modulate = Color(0.466, 0.466, 0.466, 1.0)
	#$Clock/ClockFace.modulate = Color(0.267, 0.167, 0.027, 1.0)
	await get_tree().create_timer(3.0).timeout
	$CreepyFingers.play()
	await get_tree().create_timer(5.0).timeout
	$CreepyFingers.visible = false
	play_scare.emit()
	$loudbuzz.play()
