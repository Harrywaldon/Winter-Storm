extends Sprite2D


func _ready() -> void:
	if Gameevent.vase_broken:
		self.texture = load('res://Drawings/VaseBroken.svg')
		
func vase_broken():
	$AudioStreamPlayer.play()
	self.texture = load('res://Drawings/VaseBroken.svg')
