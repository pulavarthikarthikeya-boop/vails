extends Area2D

@export var clue_id="note_03"
@export var required_clue="note_01"
var collected=false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if collected:
		return
		if body.name.contains("mathew"):
			if GameState.has_clue(required_clue):
				collected=true
				GameState.add_clue(clue_id)
				print("hidden clue found:"+clue_id)
				hide()
			else:
				print("something feels missing here.....")
				
