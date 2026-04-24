extends Node2D


var score1 = 0
var score2 = 0


var difficulty = 1

var path = "user://userdata.save"


var hey: bool = false

var resolution_index = 0
var is_fullscreen = false

func _ready() -> void:
	load_data()

func _init() -> void:
	if OS.is_debug_build():
		path = "user://userdata_debug.save"
	else:
		path = "user://userdata_release.save"
	

func save_data() -> void:
	var data = {
		"score1": score1,
		"score2": score2,
		"hey": hey,
		"difficulty": difficulty,
		"resolution_index": resolution_index,
		"is_fullscreen": is_fullscreen,
	}
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
	print("Saved")
	

func load_data():
	if FileAccess.file_exists(path):
		var file = FileAccess.open(path, FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			score1 = data.get("score1", 0)
			score2 = data.get("score2", 0)
			hey = data.get("hey", false)
			difficulty = data.get("difficulty", 1)
			resolution_index = data.get("resolution_index", 0)
			is_fullscreen = data.get("is_fullscreen", false)
			apply_video_settings()
			print("Loaded from: ", path)
	else:
		save_data()

func apply_video_settings():
	if is_fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		var base_res = Vector2(1152, 648)
		var scales = [1.0, 0.75, 0.5, 0.25]
		get_window().size = Vector2i(base_res * scales[resolution_index])
		
		await get_tree().process_frame
		center_window()

func center_window() -> void:
	var screen_id = get_window().current_screen
	var screen_rect = DisplayServer.screen_get_usable_rect(screen_id)
	var window_size = get_window().size
	var screen_center = Vector2(screen_rect.position) + (Vector2(screen_rect.size) / 2.0)
	var window_offset = Vector2(window_size) / 2.0
	get_window().position = Vector2i(screen_center - window_offset)
