extends Area2D

@export var switch_id= "lever_01"
var activated = false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if not activated and body.name.contains("mathew"):
		activated = true
		print("Activated switch:"+switch_id)
		
