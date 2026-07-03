extends Control

@onready var sfx_volume_slider: HSlider = %SFXVolumeSlider
@onready var bgm_volume_slider: HSlider = %BGMVolumeSlider
@onready var master_volume_slider: HSlider = %MasterVolumeSlider


func _ready() -> void:
	master_volume_slider.value = SaveData.settings["master_volume"]
	bgm_volume_slider.value = SaveData.settings["bgm_volume"]
	sfx_volume_slider.value = SaveData.settings["sfx_volume"]


func _on_sfx_volume_slider_value_changed(value: float) -> void:
	AudioManager.set_sfx_volume(value)
	SaveData.settings["sfx_volume"] = value
	SaveData.save()


func _on_bgm_volume_slider_value_changed(value: float) -> void:
	AudioManager.set_bgm_volume(value)
	SaveData.settings["bgm_volume"] = value
	SaveData.save()


func _on_master_volume_slider_value_changed(value: float) -> void:
	AudioManager.set_master_volume(value)
	SaveData.settings["master_volume"] = value
	SaveData.save()


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/MainMenu.tscn")
