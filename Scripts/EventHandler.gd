extends Sprite2D

@export var AnimationName: String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if AnimationName:
		$Animation.play(AnimationName)
	
# Called when the node enters the scene tree for the first time.
func _area_clicked(area_name: String):
	if get_node(area_name).visible == false:
		print("item not visible, setting to true")
		get_node(area_name).visible = true
		return
	print("item IS visible, turing off")
	get_node(area_name).visible = false
