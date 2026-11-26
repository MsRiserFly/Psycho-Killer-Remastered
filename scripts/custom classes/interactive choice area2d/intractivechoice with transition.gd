extends InteractiveChoiceArea2D
class_name InteractiveChoiceTransition

@onready var animation_player: AnimationPlayer = $'../AnimationPlayer'

func _go_to_choiced_scene():
	if animation_player:
		animation_player.play('fade to black amiga')
		await animation_player.animation_finished
		print("ok it did finished")
		if next_choiced_scene:
			get_tree().change_scene_to_file(next_choiced_scene)
