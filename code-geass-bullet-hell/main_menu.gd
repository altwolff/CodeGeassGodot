extends Node2D

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_start_button_pressed() -> void:
	if GameStats:
		GameStats.reset()
	
	get_tree().change_scene_to_file("res://Main.tscn")
