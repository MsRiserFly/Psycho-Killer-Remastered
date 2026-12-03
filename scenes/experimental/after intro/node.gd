extends Node

func _ready() -> void:
	#print(GlobalVariables.last_checkpoint)
	GlobalVariables.last_checkpoint = get_tree().current_scene.scene_file_path
	print(GlobalVariables.last_checkpoint)
	#print(get_tree().current_scene)
	#print(get_tree().current_scene.get_path())
	#print(get_tree().current_scene.scene_file_path)
	
	#go to save location such as user://save/
	#if save.txt exist go down
	#else make a save file
	#put the last checkpoint to the save file
	#use resource saver
