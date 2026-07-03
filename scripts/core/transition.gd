extends CanvasLayer

@onready var animation: AnimationPlayer = $AnimationPlayer

func change_scene(path: String) -> void:
	animation.play("wipe_out")
	await animation.animation_finished

	get_tree().change_scene_to_file(path)

	animation.play("wipe_out_2")
	await animation.animation_finished