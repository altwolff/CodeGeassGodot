extends Node2D

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	var score_label = get_node_or_null("CanvasLayer/ScoreLabel") 
	if score_label and GameStats:
		var final_score = GameStats.calculate_score()
		score_label.text = "SCORE: " + str(final_score)

func _on_retry_button_pressed() -> void:
	if GameStats:
		GameStats.reset()
	get_tree().change_scene_to_file("res://Main.tscn")

func _on_retry_pressed() -> void:
	_on_retry_button_pressed() 

func _on_quit_pressed() -> void:
	var tree = get_tree()
	if tree:
		tree.quit()
