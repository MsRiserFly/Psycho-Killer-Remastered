extends AnimationPlayer
class_name AnimationPlayer_Interactive

@export_file_path("*.tscn") var next_scene_path_animationplayer

func _ready() -> void:
	if not is_connected('animation_finished',_on_animationplayer_finished):
		animation_finished.connect(_on_animationplayer_finished)
	
	
	if get_animation_list().size() > 0:
		if get_animation_list()[0] == "RESET":
			#(get_animation_list()[1])
			autoplay = get_animation_list()[1]
		else:
			#(get_animation_list()[0])
			autoplay = get_animation_list()[0]
	
	
func _on_animationplayer_finished(anim_name: StringName):
	if next_scene_path_animationplayer:
		get_tree().change_scene_to_file(next_scene_path_animationplayer)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed('ui_accept'):
		animation_finished.emit(current_animation)
