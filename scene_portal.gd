extends Area2D
@export_file("*.tscn")var target_scene_path:String=""
@export var required_flag:String=""
@export var save_on_enter:bool=true
 
var is_transitioning:bool=false

func _ready()->void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
		
func _on_body_entered(body:Node2D)->void:
	if is_transitioning or not body.is_in_group("player"):
		return
		
	if required_flag!="":
		var flags:Dictionary=SaveManager.data.get("flags",{})
		if not bool(flags.get(required_flag,false)):
			print("Portal locked.Mising flag:",required_flag)
			return
			
		if target_scene_path=="" or not ResourceLoader.exists(target_scene_path):
			print("Invalid target scene path:", target_scene_path)
			return
			
			is_transitioning=true
			if save_on_enter:
				SaveManager.save_game(target_scene_path)
			get_tree().call_deferred("change_scene_to_file",target_scene_path)
