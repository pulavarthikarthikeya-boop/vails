extends Area2D

@export var respawn_position:Vector2=Vector2(120,120)

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathew"):
		body.global_position=respawn_position
		
