extends Control

func _ready()->void:
	$VBoxContainer/play_btn.pressed.connect(_on_play)
	$VBoxContainer/quit_btn.pressed.connect(_on_quit)
	var continue_btn:=get_node_or_null("VBoxContainer/continue_btn")as Button
	if continue_btn!=null:
		continue_btn.pressed.connect(_on_continue)
		continue_btn.disabled=not FileAccess.file_exists(SaveManager.PATH)
func _on_play()->void:
	SaveManager.reset_save("res://test_world.tscn")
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
func _add_controls_hint()->void:
	var hint:=Label.new()
	hint.text="WASD:Move| Shift:Dash|Space/Click:Attack|E:Interact|Esc:Pause"
	hint.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
	hint.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	hint.offset_top=-36
	hint.offset_bottom=-10
	hint.modulate=Color(1,1,1,0.75)
	hint.add_theme_font_size_override("font_size",14)
	add_child(hint)
