extends AnimatedSprite2D

func _ready() -> void:
	if Gameevent.creepy_guy_played:
		visible = false
		
func _input(event):
	if Gameevent.creepy_guy_played:
		return
	if event is InputEventMouseMotion:
		# Double-check that it actually moved (avoids rare OS phantom events)
		if not event.relative.is_zero_approx():
			print("The cursor moved!")
			print("Movement distance this frame: ", event.relative)
			print("Current mouse position: ", event.position)
			play()
			Gameevent.creepy_guy_played = true
