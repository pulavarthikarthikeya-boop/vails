extends Control
func _ready():
	$VBoxContainer/play_btn.pressed.connect(_on_play)
	$VBoxContainer/quit_btn.pressed.connect(_on_quit)
func _on_play():
	get_tree().change_scene_to_file("res://test_world.tscn")
func _on_quit():
	get_tree().quit()
