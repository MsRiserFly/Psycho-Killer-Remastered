extends AnimationPlayer_Interactive

func _unhandled_input(event: InputEvent) -> void:
	print(get_animation(current_animation))
	#if event.is_action_pressed('ui_accept'):
		
