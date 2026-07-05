extends Sprite2D

signal play_scare

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$flourescent.play()
	await get_tree().create_timer(2.0).timeout
	$flourescent.stop()
	Gameevent.sound_player.stop()
	$bulbbreak.play()
	$Clock/ClockFace.modulate = Color(0.267, 0.167, 0.027, 1.0)
	$PointLight2D.visible = false
	await get_tree().create_timer(2.0).timeout
	play_scare.emit()
