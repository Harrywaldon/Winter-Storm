extends Area2D

@export var parent_path: String # path to the hitbox node of the 2Dsprite to be hidden
@export var level: int
@export var takeable: bool = false
@export var item_name: String
signal take

signal go_back()

func _ready():
	Gameevent.level_change.connect(check)
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		if takeable:
			Inventory.add_item(item_name)
			take.emit()
		go_back.emit()
		
func check():
	print(Gameevent.level)
	if Gameevent.level == level:
		self.input_pickable = true
		return
	self.input_pickable = false

func disable():
	self.input_pickable = false
	
