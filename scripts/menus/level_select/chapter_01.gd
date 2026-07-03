extends Control
@onready var font = preload("res://assets/fonts/Amaranth-Regular.ttf")


const LEVELS = [
	"res://levels/ch_01/level_01.json",
	"res://levels/ch_01/level_02.json",
]


func _ready() -> void:
	AudioManager.play_bgm(AudioManager.BGM.MAIN_MENU)


func _on_button_pressed() -> void:
	pass


func _on_button_pressed_2() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/level_select/Chapter2.tscn")
