extends Control
@export var start_scene_path:String="res://test_world.tscn"
@export var menu_scene_path:String="res://mainmenu.tscn"
@onready var title_label:Label=$VBoxContainer/TitleLabel
@onready var sub_label:Label=$VBoxContainer/SubLabel

func _ready() -> void:
	if SaveManager.get_flag("ending_fallen"):
		title_label.text="THE VEIL STANDS"
		sub_label.text="Mathew fell before the Veil Warden. The fight continues in Echo..."
	elif SaveManager.get_flag("ending_break"):
		title_label.text="THE VEIL IS BROKEN!"
		sub_label.text="Mathew shattered the seal .the truth escapes into the world"
	else:
		title_label.text="THE ARCHIVE HOLDS"
		sub_label.text="Mathew walked away and left the warning intact"
	title_label.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
	sub_label.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
	
func _on_replay_button_pressed()->void:
	SaveManager.reset_save(start_scene_path)
	get_tree().change_scene_to_file(start_scene_path)
	
func _on_main_menu_pressed()->void:
	get_tree().change_scene_to_file(menu_scene_path)
	
func _on_quit_button_pressed()->void:
	get_tree().quit()
