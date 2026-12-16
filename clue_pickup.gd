extends Area2D

@export var clue_id="note_01"
@export var one_shot=true

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
		if body.name.contains("mathew"):
			GameState.add_clue(clue_id)
			if one_shot:
				queue_free()
