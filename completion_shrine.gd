extends Area2D

@export var required_clue="note_03"
@export var clear_line="vails demo loop complete.allclues verified."
@export var locked_line="missing final clueto find the run."
var completed=false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if completed:
		return 
		if body.name.contains("mathew"):
			if GameState.has_clue(required_clue):
				completed=true
				print(clear_line)
			else:
				print(locked_line)
				
