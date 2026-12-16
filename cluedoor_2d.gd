extends StaticBody2D

@export var required_clue_id="note_01"

func _process(_delta):
	if GameState.has_clue(required_clue_id):
		queue_free()
		
