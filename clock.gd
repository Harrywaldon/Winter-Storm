extends Node2D

var active_hand

var priority := {
	"Hand1": 1,
	"Hand2": 2,
	"Hand3": 3,
	"Hand4": 4
}

func request_drag(hand):
	if active_hand == null:
		active_hand = hand
		hand.start_drag()
		return

	# Compare priorities
	if priority[hand.name] > priority[active_hand.name]:
		active_hand.stop_drag()
		active_hand = hand
		hand.start_drag()

func release_drag(hand):
	if active_hand == hand:
		active_hand.stop_drag()
		active_hand = null

func deactivate_clock() -> void:
	get_parent().get_parent().input_pickable = false
