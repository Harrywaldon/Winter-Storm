extends Sprite2D

func takeItem():
	self.visible = false
	Gameevent.pants_taken = true


func _notification(what):
	if what == NOTIFICATION_ENTER_TREE:
		if Gameevent.pants_taken:
			self.visible = false
	if what == NOTIFICATION_VISIBILITY_CHANGED:
		if Gameevent.pants_taken:
			self.visible = false
