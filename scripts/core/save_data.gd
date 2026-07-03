class_name SaveData

static var level_progress: Dictionary = {}


static func set_stars(level_path: String, stars: int) -> void:
	var best := get_stars(level_path)

	if stars > best:
		level_progress[level_path] = stars


static func get_stars(level_path: String) -> int:
	return level_progress.get(level_path, 0)


static func is_completed(level_path: String) -> bool:
	return get_stars(level_path) > 0


static func reset() -> void:
	level_progress.clear()