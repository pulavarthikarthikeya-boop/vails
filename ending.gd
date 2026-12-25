extends Control
@export var start_scene_path:String="res://the_crypt_world.tscn"
@export var menu_scene_path:String="res://mainmenu.tscn"
func _on_replay_button_pressed()->void:
	SaveManager.data={
		"scene":start_scene_path,
		"max_hp_bonus":0,
		"attack_bonus":0,
		"flags":{}
	}
	SaveManager.save_game(start_scene_path)
	get_tree().change_scene_to_file(start_scene_path)
func _on_menu_button_pressed()->void:
	get_tree().change_scene_to_file(menu_scene_path)
func _on_quit_button_pressed()->void:
	get_tree().quit()


func _on_main_menu_pressed() -> void:
	pass # Replace with function body.
