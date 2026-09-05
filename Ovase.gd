extends Sprite2D


func _ready() -> void:
	if Gameevent.vase_broken:
		self.texture = load('res://Drawings/VaseBroken.svg')
		$VaseHitbox/bold.texture = load('res://Drawings/VaseBroken.svg')
		
		
func vase_broken():
	self.texture = load('res://Drawings/VaseBroken.svg')
	$VaseHitbox/bold.texture = load('res://Drawings/VaseBroken.svg')
