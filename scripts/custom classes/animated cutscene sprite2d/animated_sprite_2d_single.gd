extends AnimatedSprite2D
class_name AnimatedCutsceneSprite2D_single

@export_file("*.tscn") var next_scene_path

func _ready() -> void:
	fit_to_viewport()
	play()
	if not animation_finished.is_connected(_on_finished_animation):
		animation_finished.connect(_on_finished_animation)

func fit_to_viewport():
	if sprite_frames:
		if sprite_frames.get_frame_count(sprite_frames.get_animation_names()[0]):
			var texture : Texture2D= sprite_frames.get_frame_texture(
				sprite_frames.get_animation_names()[0],
				0
			)

			var viewport_size: Vector2 = get_viewport_rect().size
			var image_size: Vector2 = texture.get_size()

			var scale_x: float = viewport_size.x / image_size.x
			var scale_y: float = viewport_size.y / image_size.y

			scale = Vector2(scale_x, scale_y)
			position = viewport_size / 2

func fit_to_viewport_spriteframe(_sprite_frames : SpriteFrames):
	if _sprite_frames:
		if _sprite_frames.get_frame_count(_sprite_frames.get_animation_names()[0]):
			var texture : Texture2D= _sprite_frames.get_frame_texture(
				_sprite_frames.get_animation_names()[0],
				0
			)

			var viewport_size: Vector2 = get_viewport_rect().size
			var image_size: Vector2 = texture.get_size()

			var scale_x: float = viewport_size.x / image_size.x
			var scale_y: float = viewport_size.y / image_size.y

			scale = Vector2(scale_x, scale_y)
			position = viewport_size / 2

func _on_finished_animation():
	if next_scene_path:
		AmigaTransition.change_scene_to(next_scene_path)
	else:
		print("No next scene path assigned for ", get_tree().current_scene.get_path())
