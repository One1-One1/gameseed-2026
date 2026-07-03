extends Control

@onready var font = preload("res://assets/fonts/Amaranth-Regular.ttf")


const LEVELS = [
	"res://levels/ch_02/level_01.json",
	"res://levels/ch_02/level_02.json",
	"res://levels/ch_02/level_03.json",
	"res://levels/ch_02/level_04.json",
	"res://levels/ch_02/level_05.json",
]

func _ready() -> void:
	AudioManager.play_bgm(AudioManager.BGM.MAIN_MENU)


func _on_button_pressed() -> void:
	await Transition.change_scene("res://scenes/menus/level_select/Chapter1.tscn")


func _on_button_pressed_2() -> void:
	pass


func _on_main_menu_button_pressed() -> void:
	await Transition.change_scene("res://scenes/menus/MainMenu.tscn")
