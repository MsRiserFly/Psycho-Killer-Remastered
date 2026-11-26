extends AnimatedCutsceneSprite2D_sprite_array
class_name AnimatedCutsceneSprite2D_sprite_array_transition

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _spriteframe_changer_based_on_array():
	sprite_frames = sprite_array[index_sprite_array]
	_configure_spriteframes()
	#play it
	pause()
	animation_player.play('transition black to color')
	#await animation_player.animation_finished
	play()


func _on_animation_finished():
	pause()
	animation_player.play('fade to black amiga')
	#animation_player.animation_finished
	#if sprite_array.size()-1 > index_sprite_array:
	await _next_animation()
	pause()
	animation_player.play('transition black to color')
	await animation_player.animation_finished
	play()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed('ui_accept'):
		animation_finished.emit()
		#_next_animation()
		print(index_sprite_array)
