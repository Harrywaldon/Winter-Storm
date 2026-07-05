extends Sprite2D

signal finished

var texts = ["Hey what's up I'm a rat", "Listen, there was a weird looking dude that just went upstairs",
"I wouldn't mess with 'em if I were you", "Although I don't think they'll bother you as long as you keep the lights off",
"Anyways, I gotta go. I have important rat business to attend to"]
# Called when the node enters the scene tree for the first time.
func visible() -> void:
	if Gameevent.rat_played:
		return
	await get_tree().create_timer(2.0).timeout
	for i in 287:
		$rathole/rat.position += Vector2(1, 0)
		await get_tree().create_timer(.001).timeout
	$textbubble.visible = true
	for text in texts:
		$textbubble/Label.text = text
		await get_tree().create_timer(3.0).timeout
	$textbubble/Label.text = "You know how it is.."
	for i in 287:
		$rathole/rat.position -= Vector2(1, 0)
		await get_tree().create_timer(.001).timeout
	$textbubble.visible = false
	Gameevent.rat_played = true
	finished.emit()
	
	
	
	
