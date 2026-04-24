extends Control

#region @onreadys
#Select
@onready var select_difficulty_container: VBoxContainer = $MarginContainer/SelectDifficultyContainer
@onready var easy_button: Button = $MarginContainer/SelectDifficultyContainer/EasyButton
@onready var medium_button: Button = $MarginContainer/SelectDifficultyContainer/MediumButton
@onready var hard_button: Button = $MarginContainer/SelectDifficultyContainer/HardButton
@onready var nightmare_button: Button = $MarginContainer/SelectDifficultyContainer/NightmareButton
#easy
@onready var easy: Control = $Control/Easy
@onready var easy_box_container: VBoxContainer = $Control/Easy/EasyBoxContainer
@onready var easy_texture_rect: TextureRect = $Control/Easy/EasyBoxContainer/EasyTextureRect
@onready var easy_rich_text_label: RichTextLabel = $Control/Easy/EasyBoxContainer/EasyRichTextLabel
@onready var easy_select_button: Button = $Control/Easy/EasyBoxContainer/EasySelectButton
# medium
@onready var medium: Control = $Control/Medium
@onready var medium_box_container: VBoxContainer = $Control/Medium/MediumBoxContainer
@onready var medium_texture_rect: TextureRect = $Control/Medium/MediumBoxContainer/MediumTextureRect
@onready var medium_rich_text_label: RichTextLabel = $Control/Medium/MediumBoxContainer/MediumRichTextLabel
@onready var medium_select_button: Button = $Control/Medium/MediumBoxContainer/MediumSelectButton
#Hard
@onready var hard: Control = $Control/Hard
@onready var hard_box_container: VBoxContainer = $Control/Hard/HardBoxContainer
@onready var hard_texture_rect: TextureRect = $Control/Hard/HardBoxContainer/HardTextureRect
@onready var hard_rich_text_label: RichTextLabel = $Control/Hard/HardBoxContainer/HardRichTextLabel
@onready var hard_select_button: Button = $Control/Hard/HardBoxContainer/HardSelectButton
#Nightmare
@onready var nightmare: Control = $Control/Nightmare
@onready var nightmare_box_container: VBoxContainer = $Control/Nightmare/NightmareBoxContainer
@onready var nightmare_texture_rect: TextureRect = $Control/Nightmare/NightmareBoxContainer/NightmareTextureRect
@onready var nightmare_rich_text_label: RichTextLabel = $Control/Nightmare/NightmareBoxContainer/NightmareRichTextLabel
@onready var nightmare_select_button: Button = $Control/Nightmare/NightmareBoxContainer/NightmareSelectButton
#endregion



func _ready() -> void:
	Save.load_data()
	update_selection_visuals()


#region difficulty buttons
func _on_easy_button_pressed() -> void:
	easy.show()
	medium.hide()
	hard.hide()
	nightmare.hide()


func _on_medium_button_pressed() -> void:
	easy.hide()
	medium.show()
	hard.hide()
	nightmare.hide()


func _on_hard_button_pressed() -> void:
	easy.hide()
	medium.hide()
	hard.show()
	nightmare.hide()


func _on_nightmare_button_pressed() -> void:
	easy.hide()
	medium.hide()
	hard.hide()
	nightmare.show()
#endregion


func update_selection_visuals() -> void:
	var select_buttons = [easy_select_button, medium_select_button, hard_select_button, nightmare_select_button]
	for i in range(select_buttons.size()):
		var button = select_buttons[i]
		if Save.difficulty == (i + 1):
			button.modulate = Color.GREEN 
			button.text = "EQUIPPED"
			button.disabled = true 
		else:
			button.modulate = Color.WHITE 
			button.text = "SELECT"
			button.disabled = false



func _on_easy_select_button_pressed() -> void:
	Save.difficulty = 1
	print("Easy Mode ", Save.difficulty)
	update_selection_visuals()
	Save.save_data()


func _on_medium_select_button_pressed() -> void:
	Save.difficulty = 2
	print("Medium Mode ", Save.difficulty)
	update_selection_visuals()
	Save.save_data()


func _on_hard_select_button_pressed() -> void:
	Save.difficulty = 3
	print("Hard Mode ", Save.difficulty)
	Save.save_data()
	update_selection_visuals()


func _on_nightmare_select_button_pressed() -> void:
	Save.difficulty = 4
	print("Nightmare Mode ", Save.difficulty)
	Save.save_data()
	update_selection_visuals()
