extends Sprite2D

func takeItem():
	self.visible = false
	Gameevent.greenhouse_key_taken = true


func _notification(what):
	if what == NOTIFICATION_ENTER_TREE:
		if Gameevent.greenhouse_key_taken:
			self.visible = false
	if what == NOTIFICATION_VISIBILITY_CHANGED:
		if Gameevent.greenhouse_key_taken:
			self.visible = false
	
