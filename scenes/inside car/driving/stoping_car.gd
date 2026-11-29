extends AnimatedCutsceneSprite2D_single

##this script is exclusive for fail stoping car that leads to explosion
##this scene doesn't have transation unlike others
func _on_finished_animation():
	get_tree().change_scene_to_file(next_scene_path)
