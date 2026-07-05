extends Area2D


func _ready() -> void:
	if Gameevent.creepy_hands_played:
		$CreepyFingers.visible = false
		
func _input(event):
	if Gameevent.creepy_hands_played:
		return
		
	if event is InputEventMouseMotion:
		# Double-check that it actually moved (avoids rare OS phantom events)
		if not event.relative.is_zero_approx():
			$CreepyFingers.play()
			Gameevent.creepy_hands_played = true
