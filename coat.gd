extends Sprite2D

func takeItem():
	self.visible = false
	Gameevent.coat_taken = true


func _notification(what):
	if what == NOTIFICATION_ENTER_TREE:
		if Gameevent.coat_taken:
			self.visible = false
	if what == NOTIFICATION_VISIBILITY_CHANGED:
		if Gameevent.coat_taken:
			self.visible = false

func _process(delta: float) -> void:
	if Gameevent.level == 1:
		z_index = -1
	else:
		z_index = 0
