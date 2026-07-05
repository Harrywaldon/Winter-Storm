extends Node2D

@export var volume: int = -100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not Gameevent.sound_player.playing:
		Gameevent.play_blizzard(volume)
		return
	Gameevent.sound_player.volume_db = volume
	
