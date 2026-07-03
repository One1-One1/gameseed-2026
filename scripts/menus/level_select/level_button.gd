class_name LevelButton
extends TextureButton

@onready var level_number_label: Label = %LevelNumber
@onready var checkmark: TextureRect = %Checkmark

@export var level_number: String
@export_file("*.json") var level_path: String
@export var button_texture: Texture2D
@export var chapter := 1
@export_file("*.tscn") var chapter_scene: String


func _ready() -> void:
	level_number_label.text = str(level_number)
	checkmark.visible = SaveData.is_completed(level_path)
	self.texture_normal = button_texture


func _pressed() -> void:
	Game.current_level_path = level_path
	Game.current_chapter = chapter
	Game.current_chapter_scene = chapter_scene

	get_tree().change_scene_to_file("res://scenes/levels/Game.tscn")
