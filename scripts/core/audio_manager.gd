extends Node

enum UI {
	CLICK,
	STAR
}

enum SFX {
	MOVE,
	DASH,
	TALK,
	DIE,
	PIRATE_NOTICE,
}

enum BGM {
	MAIN_MENU,
	GAME,
}

@onready var bgm_player: AudioStreamPlayer = $BGMPlayer
@onready var ui_player: AudioStreamPlayer = $UIPlayer
@onready var sfx_player: AudioStreamPlayer = $SFXPlayer

const UI_SOUNDS: Dictionary = {
	UI.CLICK: preload("res://assets/sfx/ui/click.wav"),
	UI.STAR: preload("res://assets/sfx/ui/starsound.wav")
}

const SFX_SOUNDS: Dictionary = {
	SFX.MOVE: preload("res://assets/sfx/player/move.wav"),
	SFX.DASH: preload("res://assets/sfx/player/dash.wav"),
	SFX.TALK: preload("res://assets/sfx/ui/talk.wav"),
	SFX.DIE: preload("res://assets/sfx/player/death.wav"),
	SFX.PIRATE_NOTICE: preload("res://assets/sfx/entities/alert.wav"),
}

const BGM_SOUNDS: Dictionary = {
	BGM.MAIN_MENU: preload("res://assets/bgm/spacebound_01ost.wav"),
	BGM.GAME: preload("res://assets/bgm/spacepuzzle_02ost.wav"),
}


func _ready() -> void:
	sfx_player.stream = AudioStreamPolyphonic.new()
	sfx_player.play()

	SaveData.load()
	set_master_volume(SaveData.settings["master_volume"])
	set_bgm_volume(SaveData.settings["bgm_volume"])
	set_sfx_volume(SaveData.settings["sfx_volume"])


func play_ui(sound: UI) -> void:
	var stream: AudioStream = UI_SOUNDS.get(sound, null)

	if stream:
		ui_player.stream = stream
		ui_player.play()


func play_sfx(sound: SFX) -> void:
	var stream = SFX_SOUNDS.get(sound, null)
	if not stream:
		return

	var playback = sfx_player.get_stream_playback() as AudioStreamPlaybackPolyphonic
	
	if sound == SFX.TALK:
		playback.play_stream(stream, 0, 0, randf_range(0.9, 1.1))
	else:
		playback.play_stream(stream)


func play_bgm(track: BGM) -> void:
	var stream: AudioStream = BGM_SOUNDS.get(track)

	if stream == null:
		return

	if bgm_player.stream == stream and bgm_player.playing:
		return

	bgm_player.stream = stream
	bgm_player.play()


func stop_bgm() -> void:
	bgm_player.stop()


func set_master_volume(volume: float) -> void:
	var bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, linear_to_db(volume))


func set_bgm_volume(volume: float) -> void:
	var bus = AudioServer.get_bus_index("BGM")
	AudioServer.set_bus_volume_db(bus, linear_to_db(volume))


func set_sfx_volume(volume: float) -> void:
	var bus = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(bus, linear_to_db(volume))
