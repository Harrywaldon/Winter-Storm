extends PointLight2D

@export var level: int = 0
var currently_on = true
var normal_energy = energy
# Called when the node enters the scene tree for the first time.
func _ready():
	Gameevent.level_change.connect(_visibility_changed)
	
func _visibility_changed() -> void:
	if currently_on:
		energy = 0
		currently_on = false
	else:
		energy = normal_energy
		currently_on = true 
		
func check():
	if Gameevent.level == level:
		self.visible = true
		return
	self.visible = false
