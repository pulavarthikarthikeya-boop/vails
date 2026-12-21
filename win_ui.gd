extends CanvasLayer
func _ready():
	$restart_btn.pressed.connect(_on_restart)
	$menu_btn.pressed.connect(_on_menu)
func _on_restart():
	get_tree().reload_current_scene()
func _on_menu():
	get_tree().change_scene_to_file("res://mainmenu.tscn")
