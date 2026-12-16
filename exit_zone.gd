extends Area2D

@export var required_clue_id="note_02"
@export var locked_message="still missing a clue before leaving this spot."
@export var unlocked_message="all missing a clue before leaving this spot."

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathew"):
		if GameState.has_clue(required_clue_id):
			print(unlocked_message)
		else:
			print(locked_message)
