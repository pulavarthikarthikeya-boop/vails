extends Node2D
func _ready()->void:
	if scene_file_path!="":
		SaveManager.save_game(scene_file_path)
		print("Checkpoint saved:", scene_file_path)
