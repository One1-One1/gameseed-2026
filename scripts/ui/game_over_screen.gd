extends Control

func _on_button_pressed() -> void:
	await Transition.change_scene("res://scenes/levels/Game.tscn")


func _on_button_pressed_2() -> void:
	await Transition.change_scene(Game.current_chapter_scene)
