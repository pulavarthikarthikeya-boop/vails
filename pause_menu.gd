extends CanvasLayer

@export var menue_scene_path:String="res://mainmenu.tscn"

var is_paused:bool=false

@onready var menu_panel:Control=get_node_or_null("MenuPanel")as Control
@onready var resume_button:Button=get_node_or_null("MenuPanel/VBoxContainer/ResumeButton")as Button
@onready var save_button:Button=get_node_or_null("MenuPanel/VBoxContainer/SaveButton")as Button
@onready var restart_button:Button=get_node_or_null("MenuPanel/VBoxContainer/RestartButton")as Button
@onready var main_menu_button:Button=get_node_or_null("MenuPanel/VBoxContainer/MainMenuButton")as Button
@onready var quit_button:Button=get_node_or_null("MenuPanel/VBoxContainer/QuitButton")as Button

func _ready()->void:
	process_mode=Node.PROCESS_MODE_ALWAYS
	visible=false
	if menu_panel!=null:
		menu_panel.visible=false
	if resume_button!=null:
		resume_button.pressed.connect(_on_resume_pressed)
	if save_button!=null:
		save_button.pressed.connect(_on_save_pressed)
	if  restart_button!=null:
		restart_button.pressed.connect(_on_restart_pressed)
	if main_menu_button!=null:
		main_menu_button.pressed.connect(_on_main_menu_pressed)
	if quit_button!=null:
		quit_button.pressed.connect(_on_quit_pressed)
		
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		var d=get_tree().current_scene.get_node_or_null("dialogueUI")
		if d and d._is_open:
			return
		toggle_pause()
		get_viewport().set_input_as_handled()
		
func toggle_pause()->void:
	set_paused(not is_paused)
	
func set_paused(pause_state:bool)->void:
	is_paused=pause_state
	get_tree().paused=is_paused
	visible=is_paused
	if menu_panel!=null:
		menu_panel.visible=is_paused
		
func _on_resume_pressed()->void:
	set_paused(false)
	
func _on_save_pressed()->void:
	var current_scene:Node=get_tree().current_scene
	if current_scene!=null and current_scene.scene_file_path!="":
		SaveManager.save_game(current_scene.scene_file_path)
		print("Game saved from pause menu")
		
func _on_restart_pressed()->void:
	set_paused(false)
	get_tree().reload_current_scene()
	
func _on_quit_pressed()->void:
	get_tree().quit()
		
func _on_main_menu_pressed()->void:
	set_paused(false)
	get_tree().change_scene_to_file(menue_scene_path)
	
