extends Node

signal hide_exits()
signal show_exits()
signal show_items()
signal hide_items()
signal level_change()
signal activate_monster()

var level: int = 0
var parlor_path = 'res://Parlor.tscn'
var monster_activated = false

var hammer_taken = false
var parlor_key_taken = false
var greenhouse_key_taken = false
var coat_taken = false
var gloves_taken = false
var pants_taken = false
var boots_taken = false
var hat_taken = false

var vase_broken = false
var hallway2locked = true
var closet_locked = true
var creepy_hands_played = false
var creepy_guy_played = false
var rat_played = false

var attic_switch_index = 0
var garage_switch_index = 0
var mystery_switch_index = 0
var blizzard_sound = preload('res://Audio/blizzard.mp3')
var sound_player = AudioStreamPlayer.new()

var steps_sound = preload('res://Audio/steps.mp3')
var steps_player = AudioStreamPlayer.new()

var bedroom_scene_played = false
var broken_parlor_scene_played = false

var fireplace_solved = false
var hallway_solved = false


func _ready():
	activate_monster.connect(change_parlor)
	activate_monster.connect(update)
	add_child(sound_player)
	add_child(steps_player)
	steps_player.volume_db = 10
	steps_player.stream = steps_sound
	
func change_parlor():
	parlor_path = 'res://BrokenParlor.tscn'

func update():
	monster_activated = true
	
	
func play_blizzard(volume: int) -> void:
	sound_player.volume_db = volume
	print("playing blizzard")
	blizzard_sound.loop = true
	sound_player.stream = blizzard_sound
	sound_player.play()

func play_steps() -> void:
	steps_player.play()
	#await get_tree().create_timer(1.0).timeout
	return
	
func adjust_blizzard() -> void:
	var blizzard_tween := get_tree().create_tween()
	blizzard_tween.tween_property(sound_player, "volume_db", -10, 5)
	
	
	
	
	

	
