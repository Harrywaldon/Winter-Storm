extends Sprite2D

func takeItem():
	self.visible = false
	Gameevent.gloves_taken = true


func _notification(what):
	if what == NOTIFICATION_ENTER_TREE:
		if Gameevent.gloves_taken:
			self.visible = false
	if what == NOTIFICATION_VISIBILITY_CHANGED:
		if Gameevent.gloves_taken:
			self.visible = false
	
