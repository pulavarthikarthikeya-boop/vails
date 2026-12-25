extends Area2D
signal collected(key_flag:String)
@export var flag_name:String=""
@export var pickup_label:String="Key"
@export var save_on_pickup:bool=true
var is_collected:bool=false
func _ready()->void:
	if not SaveManager.data.has("flags"):
		SaveManager.data["flags"]={}
	var flags:Dictionary=SaveManager.data["flags"]
	if flag_name!=""and bool(flags.get(flag_name,false)):
		queue_free()
		return
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node2D)->void:
	if is_collected or not body.is_in_group("player"):
		return
	is_collected=true
	if flag_name!="":
		var flags:Dictionary=SaveManager.data["flags"]
		flags[flag_name]=true
		SaveManager.data["flags"]=flags
	if save_on_pickup:
		var current_scene:Node=get_tree().current_scene
		if current_scene!=null and current_scene.scene_file_path!="":
			SaveManager.save_game(current_scene.scene_file_path)
	print("Collected",pickup_label,".Flag set:",flag_name)
	collected.emit(flag_name)
	queue_free()
	
