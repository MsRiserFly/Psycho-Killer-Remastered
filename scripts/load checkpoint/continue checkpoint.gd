extends Area2D

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		print(GlobalVariables.last_checkpoint)
		if GlobalVariables.last_checkpoint:
			AmigaTransition.change_scene_to(GlobalVariables.last_checkpoint)
		pass
		#GlobalVariables
