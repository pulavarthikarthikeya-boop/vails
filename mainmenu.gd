extends Control

func _ready()->void:
	$VBoxContainer/play_btn.pressed.connect(_on_play)
	$VBoxContainer/quit_btn.pressed.connect(_on_quit)
	var continue_btn:=get_node_or_null("VBoxContainer/continue_btn")as Button
	if continue_btn!=null:
		continue_btn.pressed.connect(_on_continue)
		continue_btn.disabled=not FileAccess.file_exists(SaveManager.Path)
		
func _on_play()->void:
	ClueRegistery.reset_clues()
	SaveManager.data={
		"scene":"res://test_world.tsnc",
		"max_hp_bonus":0,
		"attack_bonus":0,
		"flags":{},
		"clues":[]
	}
	SaveManager.save_game("res://test_world.tscn")
	get_tree().change_scene_to_file("res://test_world.tscn")

func _on_quit()->void:
	get_tree().quit()

func _on_continue()->void:
	if not SaveManager.load_game():
		print("No save file found")
		return
		
		var saved_scene_path:String=str(SaveManager.data.get("scene",""))
		if saved_scene_path=="" or not ResourceLoader.exists(saved_scene_path):
			print("saved scene not found:", saved_scene_path)
			return
			get_tree().change_scene_to_file(saved_scene_path)
