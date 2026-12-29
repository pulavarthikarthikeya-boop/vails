extends Node
const PATH="user://save.json"
var data:Dictionary={"scene":"","max_hp_bonus":0,"attack_bonus":0,"flags":{}}
func save_game(scene_path:String="")->void:
	if scene_path!="":
		data["scene"]=scene_path
	data["clues"]=ClueRegistery.get_all_clues()
	var f:=FileAccess.open(PATH,FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(data))
		f.close()
func load_game()->bool:
	if not FileAccess.file_exists(PATH):
		return false
	var f:=FileAccess.open(PATH,FileAccess.READ)
	if f==null:
		return false
	var p=JSON.parse_string(f.get_as_text())
	f.close()
	if p is Dictionary:
		data.merge(p,true)
		ClueRegistery.import_state(data)
		return true
	return false
func set_flag(k:String,v:bool=true)->void:
	data["flags"][k]=v
func get_flag(k:String)->bool:
	return bool(data["flags"].get(k,false))
func reset_save(scene_path:String="res://test_world.tscn")->void:
	data={"scene":scene_path,"max_hp_bonus":0,"attack_bonus":0,"flags":{},"clues":[]}
	ClueRegistery.reset_clues()
	save_game(scene_path)
