extends Control


@onready var bot_difficulty: Control = $"Bot Difficulty"
@onready var screen: Control = $Screen
@onready var settings_box_container: VBoxContainer = $SettingsBoxContainer
@onready var reset_score_button: Button = $SettingsBoxContainer/ResetScoreButton


func _ready() -> void:
	bot_difficulty.hide()
	screen.hide()
	settings_box_container.set_position(Vector2(432, 70))




func _on_bot_difficulty_button_pressed() -> void:
	bot_difficulty.show()
	screen.hide()
	settings_box_container.set_position(Vector2(432, 70))


func _on_screen_button_pressed() -> void:
	bot_difficulty.hide()
	screen.show()
	settings_box_container.set_position(Vector2(844, 32))

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scene/main.tscn")


func _on_reset_score_button_pressed() -> void:
	Save.score1 = 0
	Save.score2 = 0
	reset_score_button.text = "Score Reset Success"
	print("Score Reset")
	Save.save_data()
	
