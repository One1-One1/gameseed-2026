class_name SaveData

const SAVE_PATH := "user://save.json"

static var level_progress: Dictionary = {}
static var settings: Dictionary = {
	"master_volume": 0.5,
	"bgm_volume": 0.5,
	"sfx_volume": 0.5
}


static func set_stars(level_path: String, stars: int) -> void:
	var best := get_stars(level_path)

	if stars > best:
		level_progress[level_path] = stars
		save()


static func get_stars(level_path: String) -> int:
	return level_progress.get(level_path, 0)


static func is_completed(level_path: String) -> bool:
	return get_stars(level_path) > 0


static func save() -> void:
	var data := {
		"level_progress": level_progress,
		"settings": settings
	}

	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))


static func load() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)

	var json := JSON.new()
	if json.parse(file.get_as_text()) != OK:
		push_error("Failed to parse save file.")
		return

	var data: Dictionary = json.get_data()
	level_progress = data.get("level_progress", {})
	settings = data.get("settings", {
		"master_volume": 0.5,
		"bgm_volume": 0.5,
		"sfx_volume": 0.5
	})


static func reset() -> void:
	level_progress.clear()
	settings = {
		"master_volume": 0.5,
		"bgm_volume": 0.5,
		"sfx_volume": 0.5
	}
	save()