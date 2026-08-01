extends PointLight2D

@export var maxenergy: float = 0
@export var minenergy: float = 0
@export var level: int = 0
var target_energy: float = 0
var activated = false

func _ready() -> void:
	if Gameevent.monster_activated:
		visible = false
		activated = true

func _process(delta):
	if activated:
		return
	if randf() < 0.1:
		target_energy = randf_range(minenergy, maxenergy)
	energy = lerp(energy, target_energy, delta * 5.0)
	if Gameevent.level != level:
		self.visible = false
	else:
		self.visible = true
