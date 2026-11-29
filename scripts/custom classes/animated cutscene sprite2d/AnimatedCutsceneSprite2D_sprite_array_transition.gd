extends AnimatedCutsceneSprite2D_sprite_array
class_name AnimatedCutsceneSprite2D_sprite_array_transition

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _spriteframe_changer_based_on_array():
	sprite_frames = sprite_array[index_sprite_array]
	_configure_spriteframes()
	#play it
	pause()
	if index_sprite_array == 0:
		AmigaTransition.start_transition()
	else:
		AmigaTransition.end_transition()
	#await animation_player.animation_finished
	play()


func _on_animation_finished():
	pause()
	AmigaTransition.start_transition()
	#animation_player.animation_finished
	#if sprite_array.size()-1 > index_sprite_array:
	await _next_animation()
	pause()
	AmigaTransition.end_transition()
	await animation_player.animation_finished
	play()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed('ui_accept'):
		animation_finished.emit()
		#_next_animation()
		print(index_sprite_array)
