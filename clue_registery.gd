extends Node
class_name ClueRegistryService

signal clue_added(clue_id:String,total_count:int)
signal clues_reset
var _clues:Dictionary={}
func add_clue(clue_id:String)->bool:
	var normalised:=clue_id.strip_edges()
	if normalised.is_empty():
		push_warning("ClueRegistery.add_clue rejected an empty clue_id")
		return false
	if _clues.has(normalised):
		return false
	_clues[normalised]=true
	clue_added.emit(normalised,_clues.size())
	return true
func has_clue(clue_id:String)->bool:
	var normalised:=clue_id.strip_edges()
	return _clues.has(normalised)
func get_clue_count()->int:
	return _clues.size()
func get_all_clues()->Array[String]:
	var keys:Array[String]=[]
	for entry in _clues.keys():
		keys.append(str(entry))
	keys.sort()
	return keys
		
func export_state()->Dictionary:
	return{
		"clues":get_all_clues()
	}
func import_state(state:Dictionary)->void:
	var raw_clues:Variant=state.get("clues",[])
	_clues.clear()
	if raw_clues is Array:
		for entry in raw_clues:
			var normalized:String=str(entry).strip_edges()
			if not normalized.is_empty():
				_clues[normalized]=true
				clues_reset.emit()
func reset_clues()->void:
	if _clues.is_empty():
		return
	_clues.clear()
	clues_reset.emit()
		
