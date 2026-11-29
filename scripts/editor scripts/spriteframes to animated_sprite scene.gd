@tool
extends Node

@export_tool_button("make spriteframes to scenes") var spriteframes_to_scenes_tool_button : Callable = Callable(_spriteframe_to_scene_function)

@export var sprite_array_collection : SpriteArrayCollection
@export_dir var output_export_path_scene : String = "res://scenes/experimental/intro credit/"

func _spriteframe_to_scene_function():
	print("test")
	_generate_spriteframes_to_scene()
	
func _generate_spriteframes_to_scene():
	for i in range(sprite_array_collection.SpriteArray.size()):
		var frames := sprite_array_collection.SpriteArray[i]
		if not frames:
			push_warning("Skipping null SpriteFrames at index: " + str(i))
			continue

		var current_path := _get_scene_path(i)
		var next_path := _get_scene_path(i + 1) if (i + 1 < sprite_array_collection.SpriteArray.size()) else ""

		# Instantiate your custom class directly
		var cutscene := AnimatedCutsceneSprite2D_with_transition.new()
		cutscene.name = current_path.get_file().get_basename().to_pascal_case()
		cutscene.sprite_array.append(frames)
		cutscene.next_scene_path = next_path

		# Pack and save
		var packed_scene := PackedScene.new()
		if packed_scene.pack(cutscene) == OK:
			ResourceSaver.save(packed_scene, current_path)
			print("Saved: ", current_path, " -> ", next_path)

		cutscene.queue_free()

		if Engine.is_editor_hint():
			EditorInterface.get_resource_filesystem().scan()

func _get_scene_path(index: int) -> String:
	var frames := sprite_array_collection.SpriteArray[index]
	var base_name := frames.resource_path.get_file().get_basename()
	if base_name.is_empty():
		base_name = "cutscene_%02d" % (index + 1)
	return output_export_path_scene.path_join(base_name + ".tscn")
		
#ai generated code
