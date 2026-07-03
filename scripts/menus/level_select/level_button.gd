class_name LevelButton
extends TextureButton

@onready var level_number_label: Label = %LevelNumber
@onready var checkmark: TextureRect = %Checkmark
@onready var stars := [
	%Star1,
	%Star2,
	%Star3
]


@export var level_number: String
@export_file("*.json") var level_path: String
@export var button_texture: Texture2D
@export var chapter := 1
@export_file("*.tscn") var chapter_scene: String

const STAR_FILLED = preload("res://assets/ui/star_filled.png")
const STAR_EMPTY = preload("res://assets/ui/star_empty.png")


func _ready() -> void:
	level_number_label.text = str(level_number)
	checkmark.visible = SaveData.is_completed(level_path)
	self.texture_normal = button_texture
	update_stars()


func _pressed() -> void:
	Game.current_level_path = level_path
	Game.current_chapter = chapter
	Game.current_chapter_scene = chapter_scene

	get_tree().change_scene_to_file("res://scenes/levels/Game.tscn")


func update_stars() -> void:
	var earned = SaveData.get_stars(level_path)
	checkmark.visible = earned > 0
	for i in range(3):
		stars[i].texture = STAR_FILLED if i < earned else STAR_EMPTY