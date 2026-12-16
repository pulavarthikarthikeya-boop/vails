extends  Node

signal clue_collected(clue_id:String)

var collected_clues:Array[String]=[]

func add_clue(clue_id:String)-> void:
	if clue_id=="" or clue_id in collected_clues:
		return
		collected_clues.append(clue_id)
		clue_collected.emit(clue_id)
		print("Clue recorded:",clue_id,"| Total:",collected_clues.size())
		
func has_clue(clue_id:String)->bool:
	return clue_id in collected_clues
