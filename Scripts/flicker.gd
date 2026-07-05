extends PointLight2D

@export var maxenergy: float = 0
@export var minenergy: float = 0
@export var level: int = 0
var target_energy: float = 0

func _process(delta):
	if randf() < 0.1:
		target_energy = randf_range(minenergy, maxenergy)
	energy = lerp(energy, target_energy, delta * 5.0)
	if Gameevent.level != level:
		self.visible = false
	else:
		self.visible = true
