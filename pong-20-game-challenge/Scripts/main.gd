extends Node


@onready var settings_button: Button = $Control/SettingsButton



func _on_bots_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Bots_cpu.tscn")


func _on_player_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/multiplayer_lobby.tscn")


func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/Settings.tscn")


func _on_quit_button_pressed() -> void:
	Save.save_data()
	get_tree().quit()
