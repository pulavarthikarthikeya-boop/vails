extends Area2D

@export var required_clue="note_03"
@export var solved="the final pattern clicks into place."
@export var locked_line="something is still unsolved here."

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	ClueRegistery.has_clue(required_clue)
	if GameState.has_clue(required_clue):
		print(solved)
	else:
		print(locked_line)
