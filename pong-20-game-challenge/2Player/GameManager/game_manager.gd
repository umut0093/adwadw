extends Node


var Players = {
	
}

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		Save.save_data()
		print("Quitting")
		get_tree().quit()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("minimize screen"):
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		Save.save_data()
	
	
	if event.is_action_pressed("esc"):
		Save.save_data()
		get_tree().change_scene_to_file("res://Scene/main.tscn")
