extends InteractiveChoiceArea2D
class_name InteractiveChoiceTransition

#@onready var animation_player: AnimationPlayer = $'../AnimationPlayer'

func _go_to_choiced_scene():
	if next_choiced_scene:
		AmigaTransition.change_scene_to(next_choiced_scene)
