extends AnimationPlayer
class_name AnimationPlayer_Interactive

@export_file_path("*.tscn") var next_scene_path_animationplayer

func _ready() -> void:
	if not is_connected('animation_finished',_on_animationplayer_finished):
		animation_finished.connect(_on_animationplayer_finished)
	
	
	#if get_animation_list().size() > 0:
		#if get_animation_list()[0] == 'RESET':
			#print('Animation reset found')
		#if get_animation_list().size() > 1:
			#if get_animation_list()[1] == 'RESET':
				#print('Animation reset found')
			#if get_animation_list().size() > 2:
				#if get_animation_list()[2] == 'RESET':
						#print('Animation reset found')
			#i could use for loop?
	
	for n in get_animation_list():
		if n == "RESET":
			print('Animation reset found in ', get_tree().current_scene.scene_file_path)
			
	
	
func _on_animationplayer_finished(anim_name: StringName):
	#if next_scene_path_animationplayer:
		#SimpleTransition.change_scene_to(next_scene_path_animationplayer)
		#removed autoload
	pass
#func _unhandled_input(event: InputEvent) -> void:
	#if event.is_action_pressed('ui_accept'):
		#animation_finished.emit(current_animation)
