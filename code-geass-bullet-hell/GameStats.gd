extends Node

var time_elapsed: float = 0.0
var timer_active: bool = false
var last_player_health: int = 0

func _process(delta):
	if timer_active:
		time_elapsed += delta

func get_time_string() -> String:
	var minutes = int(time_elapsed) / 60
	var seconds = int(time_elapsed) % 60
	return "%02d:%02d" % [minutes, seconds]

func calculate_score() -> int:
	var health_bonus = last_player_health * 100
	var time_penalty = int(time_elapsed) * 10
	var total = health_bonus - time_penalty
	return max(0, total) 

func reset():
	time_elapsed = 0.0
	last_player_health = 100
	timer_active = true
