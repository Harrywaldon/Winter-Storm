extends Sprite2D

@onready var digit1: int = $LockHitbox/inspect/object/Digit1.count
@onready var digit2: int = $LockHitbox/inspect/object/Digit2.count
@onready var digit3: int = $LockHitbox/inspect/object/Digit3.count
@onready var digit4: int = $LockHitbox/inspect/object/Digit2.count

@export var passcode: String
@export var new_texture_path: String
@export var bold_texture_path: String
@export var inspect_texture_path: String

var new_texture: Texture2D
var bold_texture: Texture2D
var inspect_texture: Texture2D

func _ready():
	new_texture = load(new_texture_path)
	bold_texture = load(bold_texture_path)
	inspect_texture = load(inspect_texture_path)
	
	if Gameevent.fireplace_solved:
		$LockHitbox/inspect.texture = inspect_texture
		$LockHitbox/bold.texture = bold_texture
		texture = new_texture

func _on_count_updated(new_value: Variant) -> void:
	digit1 = $LockHitbox/inspect/object/Digit1.count
	digit2 = $LockHitbox/inspect/object/Digit2.count
	digit3 = $LockHitbox/inspect/object/Digit3.count
	digit4 = $LockHitbox/inspect/object/Digit4.count
	
	if passcode == str(digit1) + str(digit2) + str(digit3) + str(digit4):
		Gameevent.fireplace_solved = true
		$Unlock.play()
		await get_tree().create_timer(1).timeout
		$LockHitbox/inspect.texture = inspect_texture
		$LockHitbox/bold.texture = bold_texture
		texture = new_texture
		
		
		
