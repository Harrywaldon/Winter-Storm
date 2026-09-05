extends Sprite2D


func _ready() -> void:
	if Gameevent.vase_broken:
		self.visible = true
		
func MakeVisible():
	self.visible = true
