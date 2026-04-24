extends Control


func _on_full_screen_button_toggled(toggled_on: bool) -> void:
	Save.is_fullscreen = toggled_on
	Save.apply_video_settings()
	Save.save_data()


func _on_scale_option_button_item_selected(index: int) -> void:
	Save.resolution_index = index
	Save.is_fullscreen = (index == 0)
	Save.apply_video_settings()
	Save.save_data()
