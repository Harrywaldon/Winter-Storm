extends Label

func popup():
	self.visible = true
	await get_tree().create_timer(1.5).timeout
	self.visible = false
