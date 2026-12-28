extends Node
signal all_defeated
@export var flag_name:String=""
@export var watched_targets:Array[Node]=[]
@export var save_on_complete:bool=true
@export var remove_if_already_defeated:bool=true
var active_targets:Array[Node]=[]
var completed:bool=false
func _ready()->void:
	if not SaveManager.data.has("flags"):
		SaveManager.data["flags"]={}
	var flags:Dictionary=SaveManager.data["flags"]
	if flag_name!=""and bool(flags.get(flag_name,false)):
		completed=true
		if remove_if_already_defeated:
			for target in watched_targets:
				if is_instance_valid(target):
					target.queue_free()
		all_defeated.emit()
		set_process(false)
		return
	for target in watched_targets:
		if is_instance_valid(target):
			active_targets.append(target)
	if active_targets.is_empty():
		
		set_process(false)
func _exit_tree()->void:
	set_process(false)
func _process(delta: float) -> void:
	if completed:
		return
	for i in range(active_targets.size()-1,-1,-1):
		if not is_instance_valid(active_targets[i]):
			active_targets.remove_at(i)
	if active_targets.is_empty():
		_complete_tracker()
func _complete_tracker()->void:
	completed=true
	set_process(false)
	if flag_name!="":
		var flags:Dictionary=SaveManager.data["flags"]
		flags[flag_name]=true
		SaveManager.data["flags"]=flags
	if save_on_complete:
		var current_scene:Node=get_tree().current_scene
		if current_scene!=null and current_scene.scene_file_path!="":
			SaveManager.save_game(current_scene.scene_file_path)
	print("All targets defeated.Flag set:",flag_name)
	all_defeated.emit()
