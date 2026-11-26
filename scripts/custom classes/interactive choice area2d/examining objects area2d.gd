extends Area2D
class_name ExaminationInteractiveArea2D

@export var selected_audio_file : AudioStream
var audio_stream_player : AudioStreamPlayer

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		if not is_instance_valid(audio_stream_player):
			audio_stream_player = AudioStreamPlayer.new()
		if not audio_stream_player.is_inside_tree():
			add_child(audio_stream_player)
		if is_instance_valid(audio_stream_player):
			if audio_stream_player.is_inside_tree():
				audio_stream_player.stream = selected_audio_file
				if audio_stream_player.stream:
					if not audio_stream_player.is_playing():
						audio_stream_player.play()
