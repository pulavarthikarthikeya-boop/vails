extends Area2D

@export var clue_id="note_03"
@export var gate:StaticBody2D

var done=false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if done or not body.name.contains("mathew"):
		return
	if not GameState.has.clue(clue_id):
		print("need",clue_id)
		return
		done=true
		if gate:
			gate.open_gate()
			print("reward unlocked")
