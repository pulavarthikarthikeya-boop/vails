extends Area2D

@export var required_clue="note_03"
@export var target_gate_path:NodePath
var unlocked=false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if unlocked:
		return
		if body.name.contains("mathew"):
			if GameState.has_clue(required_clue):
				unlocked = true
				if  target_gate_path!=NodePath(""):
					var gate=get_node_or_null(target_gate_path)
					if gate!=null:
						gate.hide()
						if gate.has_node("CollisionShape2D"):
							gate.get_node("CollisionShape2D").disabled=true
						print("mystery REWARD unlocked")
					else:
						print("locked until the mystery clue is found")
						
