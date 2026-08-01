extends Sprite2D

func _on_texture_changed():
	$object.visible = false
	$object2.visible = true
	$Odisturbingdrawing.visible = true
