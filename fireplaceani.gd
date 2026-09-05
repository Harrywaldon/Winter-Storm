extends AnimatedSprite2D

func _ready() -> void:
	if Gameevent.monster_activated:
		visible = false
		$AudioStreamPlayer.stop()
	
	
