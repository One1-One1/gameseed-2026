class_name LevelButton
extends TextureButton

@export_file("*.json") var level_path: String
@export var chapter := 1
@export_file("*.tscn") var chapter_scene: String


func _pressed() -> void:
	Game.current_level_path = level_path
	Game.current_chapter = chapter
	Game.current_chapter_scene = chapter_scene

	get_tree().change_scene_to_file("res://scenes/levels/Game.tscn")
