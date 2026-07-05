extends Control

signal count_updated(new_value)

@export var count: int = 0:
	set(value):
		count = value
		emit_signal("count_updated", count)

func _ready():
	# Initialize the label
	$Label.text = str(count)

func _on_plus_pressed():
	count += 1
	if count > 9:
		count = 0
	_update_label()

func _on_minus_pressed():
	count -= 1
	if count < 0:
		count = 9
	_update_label()

func _update_label():
	$Label.text = str(count)
	
