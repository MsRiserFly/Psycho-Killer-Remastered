extends AnimatedCutsceneSprite2D_single
class_name AnimatedSprite_still_image_timer
@export_file("*.tscn") var next_scene_file
@export_range(1,10) var timer_duration : float = 1

func _ready() -> void:
	super()
	await get_tree().create_timer(timer_duration).timeout
	if next_scene_file:
		AmigaTransition.change_scene_to(next_scene_file)
