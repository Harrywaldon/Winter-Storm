extends Sprite2D

signal gun

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("ready")
	if Gameevent.bedroom_scene_played:
		visible = false
		return
	print("heh??")
	$arrow.visible = false
	modulate = Color()
	var tween := create_tween()
	tween.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 1.0), 2)
	await get_tree().create_timer(2).timeout
	$Label.visible = true
	await get_tree().create_timer(3).timeout
	$gun.play()
	$Label.visible = false
	await get_tree().create_timer(2).timeout
	visible = false
	Gameevent.bedroom_scene_played = true
	gun.emit()
	
