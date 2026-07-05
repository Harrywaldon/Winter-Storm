extends AnimatedSprite2D

func _ready():
	$tickingnoise.play()
	frame_changed.connect(_on_frame_changed)

func _on_frame_changed():
	if frame == 0 or frame == 6:
		$tickingnoise.play()
