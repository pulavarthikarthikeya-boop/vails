extends Area2D

@export var arrival_line="back at the hub with the room cleared."
var has_arrived=false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathew"):
		if not has_arrived:
			has_arrived=true
			print(arrival_line)
		else:
			print("back at the hub")
