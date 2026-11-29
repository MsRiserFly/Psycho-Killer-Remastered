extends AnimatedCutsceneSprite2D_single

@export_file("*.tscn") var next_scene_file
@export_range(1,10) var timer_duration : float = 1
@export var sprite_array_collection : SpriteArrayCollection

var current_index_sprite_array : int = 0

func _ready() -> void:
	super()
	if not animation_finished.is_connected(_on_animation_finished):
		animation_finished.connect(_on_animation_finished)
	
	if _check_for_valid_spriteframe():
		fit_to_viewport_spriteframe(sprite_array_collection.SpriteArray[0])
		#_start_spriteframe_experiment()
		sprite_frames =  sprite_array_collection.SpriteArray[current_index_sprite_array]
		play('default')

func _start_spriteframe_experiment():
	var sprite_array :Array[SpriteFrames] = sprite_array_collection.SpriteArray
	sprite_frames = sprite_array[current_index_sprite_array]
	if not is_playing():
		play()
	await animation_finished
	print(current_index_sprite_array)

	
func _on_animation_finished():
	print(current_index_sprite_array)
	var sprite_array = sprite_array_collection.SpriteArray
	current_index_sprite_array += 1
	if current_index_sprite_array < sprite_array.size():
		_transition_to_next_scene()
	else:
		print("cutscene finished")

func _transition_to_next_scene():
	AmigaTransition.change_sprite_frame_to(sprite_array_collection.SpriteArray[current_index_sprite_array])
	#sprite_frames = sprite_array_collection.SpriteArray[current_index_sprite_array]
	if not is_playing():
		play()
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed('ui_accept'):
		frame = sprite_array_collection.SpriteArray[current_index_sprite_array].get_frame_count('default')

func _check_for_valid_spriteframe() -> bool:
	if sprite_array_collection:
		if sprite_array_collection.SpriteArray.size() > 0:
			return true
		return false
	return false
