extends Control

func _ready() -> void:
	AudioManager.play_bgm(AudioManager.BGM.MAIN_MENU)
	SaveData.load()


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/level_select/Chapter1.tscn")


func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/Settings.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
