extends Control

@onready var moves_left_label: Label = %MovesLeft
@onready var parcel_status_label: Label = %ParcelStatus

@onready var parcel_image: TextureRect = %ParcelImage
@onready var player_image: TextureRect = %PlayerImage

@onready var fragile_bar: TextureProgressBar = %FragileProgressBar
@onready var flammable_bar: TextureProgressBar = %FlammableProgressBar
@onready var stopwatch: TextureProgressBar = %StopWatch
@onready var clockhand: Sprite2D = %ClockHand

@onready var three_star_label: Label = %ThreeStarLabel
@onready var two_star_label: Label = %TwoStarLabel

const PARCEL_TEXTURES = {
	Parcel.Type.NORMAL: preload("res://assets/sprites/parcel/normal.png"),
	Parcel.Type.FRAGILE: preload("res://assets/sprites/parcel/fragile.png"),
	Parcel.Type.FLAMMABLE: preload("res://assets/sprites/parcel/flammable.png"),
}

const PLAYER_TEXTURES = {
	"alive": preload("res://assets/sprites/characters/player/cahyo.png"),
	"dead": preload("res://assets/sprites/characters/player/cahyo_dead.png")
}

const FLAMMABLE_BAR_TEXTURES = {
	0: preload("res://assets/hud/bar_fire_base.png"),
	1: preload("res://assets/hud/bar_fire_1.png"),
	2: preload("res://assets/hud/bar_fire_2.png"),
	3: preload("res://assets/hud/bar_fire_3.png"),
}


func setup(player: Player, level: LevelData) -> void:
	player.moves_changed.connect(func(moves_left, max_moves):
		moves_left_label.text = str(moves_left)
		update_stopwatch(moves_left, max_moves)
		update_star_requirements(moves_left, level)
	)

	player.parcel_state_changed.connect(func():
		update_parcel_status(player)
	)

	player.parcel_type_changed.connect(func(parcel_type):
		parcel_image.texture = PARCEL_TEXTURES.get(parcel_type)
	)

	player.is_alive_changed.connect(func(is_alive):
		player_image.texture = PLAYER_TEXTURES["alive"] if is_alive else PLAYER_TEXTURES["dead"]
	)

	parcel_image.texture = PARCEL_TEXTURES.get(player.parcel_type)

	update_parcel_status(player)
	update_stopwatch(player.moves_left, player.max_moves)
	update_star_requirements(player.moves_left, level)


func update_parcel_status(player: Player) -> void:
	match player.parcel_type:
		Parcel.Type.NORMAL:
			parcel_status_label.text = ""
			fragile_bar.visible = false
			flammable_bar.visible = false

		Parcel.Type.FRAGILE:
			fragile_bar.visible = true
			flammable_bar.visible = false

			parcel_status_label.text = "FRAGILE: %d dashes left" % player.fragile_dashes
			fragile_bar.max_value = player.max_fragile_dashes
			
			var tween = create_tween()
			tween.tween_property(fragile_bar, "value", player.fragile_dashes, 0.2)
			
		Parcel.Type.FLAMMABLE:
			fragile_bar.visible = false
			flammable_bar.visible = true

			flammable_bar.max_value = 3

			if player.is_burning:
				var remaining := 4 - player.burn_turns

				parcel_status_label.text = "BURNING! %d turns left" % remaining

				var tween = create_tween()
				tween.tween_property(flammable_bar, "value", remaining, 0.2)

			else:
				flammable_bar.value = 3
				parcel_status_label.text = "HEAT: %d/3" % player.heat_gauge
				flammable_bar.texture_progress = FLAMMABLE_BAR_TEXTURES[player.heat_gauge]

		_:
			parcel_status_label.text = ""
			fragile_bar.visible = false
			flammable_bar.visible = false
			

func update_star_requirements(moves_left: int, level: LevelData) -> void:
	var three_star_threshold = level.star_thresholds[0]
	var two_star_threshold = level.star_thresholds[1]

	update_requirement(
		three_star_label,
		moves_left >= three_star_threshold,
		three_star_threshold
	)

	update_requirement(
		two_star_label,
		moves_left >= two_star_threshold,
		two_star_threshold
	)


func update_requirement(label: Label, possible: bool, threshold: int) -> void:
	if possible:
		label.text = "⭐ Moves left ≥ %d" % threshold
		label.modulate = Color.WHITE
	else:
		label.text = "❌ Moves left ≥ %d" % threshold
		label.modulate = Color(0.5, 0.5, 0.5)


func update_stopwatch(moves: int, maximum: int) -> void:
	var ratio = float(moves) / float(maximum)
	var target_val = ratio * 100
	var target_rotation = lerp(0.0, TAU, 1.0 - ratio)

	var tween = create_tween()
	tween.tween_property(clockhand, "rotation", target_rotation, 0.2)
	tween.parallel().tween_property(stopwatch, "value", target_val, 0.2)


func _on_back_pressed():
	await Transition.change_scene(Game.current_chapter_scene)


func _on_retry_pressed():
	get_tree().reload_current_scene()
