@tool
extends EditorScript

# Change these paths to match your project folders
const SOURCE_DIR := "res://assets/animated sprites/"
const SAVE_DIR := "res://resources/spriteframes/experimental/"
const FPS := 6
const LOOP := false

func _run() -> void:
	var dir := DirAccess.open(SOURCE_DIR)
	if not dir:
		push_error("Could not open source directory: " + SOURCE_DIR)
		return

	DirAccess.make_dir_recursive_absolute(SAVE_DIR)

	dir.list_dir_begin()
	var folder_name := dir.get_next()

	while folder_name != "":
		if dir.current_is_dir() and not folder_name.begins_with("."):
			_create_spriteframes_for_folder(folder_name)
		folder_name = dir.get_next()

	dir.list_dir_end()
	EditorInterface.get_resource_filesystem().scan()
	print("Done generating SpriteFrames!")

func _create_spriteframes_for_folder(folder_name: String) -> void:
	var folder_path := SOURCE_DIR.path_join(folder_name)
	var sub_dir := DirAccess.open(folder_path)
	if not sub_dir:
		return

	var png_files: Array[String] = []
	sub_dir.list_dir_begin()
	var file_name := sub_dir.get_next()

	while file_name != "":
		# Only grab .png files (ignore .import files)
		if not sub_dir.current_is_dir() and file_name.get_extension().to_lower() == "png":
			png_files.append(file_name)
		file_name = sub_dir.get_next()

	sub_dir.list_dir_end()

	if png_files.is_empty():
		return

	# Sort alphabetically so frame_0001, frame_0002... stay in exact order
	png_files.sort()

	var sprite_frames := SpriteFrames.new()
	# Rename the default animation to match the folder name (or keep "default")
	var anim_name := 'default'
	#sprite_frames.add_animation(anim_name)
	#sprite_frames.remove_animation("default")
	sprite_frames.set_animation_speed(anim_name, FPS)
	sprite_frames.set_animation_loop(anim_name, LOOP)

	for png in png_files:
		var tex: Texture2D = load(folder_path.path_join(png))
		if tex:
			sprite_frames.add_frame(anim_name, tex)

	var save_path := SAVE_DIR.path_join(folder_name + ".tres")
	var err := ResourceSaver.save(sprite_frames, save_path)
	if err == OK:
		print("Saved: ", save_path)
	else:
		push_error("Failed to save: " + save_path)

#made by gemini
