extends StaticBody2D
@export var required_clues: Array[String]=["note_01","note_02"]
func _process(_delta:float)->void:
	for clue_id in required_clues:
		if clue_id not in GameState.collected_clues:
			return
		queue_free()
