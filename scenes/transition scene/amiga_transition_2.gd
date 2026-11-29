extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect
var scene_to_load: String
var spriteframe_to_load : SpriteFrames
var color_rect_tween: Tween
@export var transition_start_duration: float = 0.6 
@export var transition_end_duration: float = 1
@export var transition_interpolation : Tween.TransitionType = Tween.TRANS_CIRC

func change_scene_to(scene_path:String):
	if color_rect_tween:
		color_rect_tween.kill()
	
	scene_to_load = scene_path
	get_tree().paused = true
	
	color_rect_tween = create_tween().set_trans(transition_interpolation)
	color_rect_tween.tween_property(color_rect, 'material:shader_parameter/fade_progress',1.0,transition_start_duration).connect("finished",_load_new_scene)
	color_rect_tween.chain().tween_property(color_rect, 'material:shader_parameter/fade_progress', 0.0, transition_end_duration)
func _load_new_scene():
	get_tree().paused = false
	get_tree().call_deferred("change_scene_to_file", scene_to_load)

func change_sprite_frame_to(_sprite_frame : SpriteFrames):
	if color_rect_tween:
		color_rect_tween.kill()
	
	spriteframe_to_load = _sprite_frame
	
	color_rect_tween = create_tween().set_trans(transition_interpolation)
	color_rect_tween.tween_property(color_rect, 'material:shader_parameter/fade_progress',1.0,transition_start_duration)
	#.connect("finished",_load_new_scene)
	color_rect_tween.chain().tween_property(color_rect, 'material:shader_parameter/fade_progress', 0.0, transition_end_duration)

func start_transition():
	if color_rect_tween:
		color_rect_tween.kill()

	color_rect_tween = create_tween().set_trans(transition_interpolation)
	color_rect_tween.tween_property(color_rect, 'material:shader_parameter/fade_progress',1.0,transition_start_duration)

func end_transition():
	color_rect_tween.chain().tween_property(color_rect, 'material:shader_parameter/fade_progress', 0.0, transition_end_duration)
