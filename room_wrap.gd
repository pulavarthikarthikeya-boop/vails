extends Area2D

@export var target_position: Vector2 = Vector2(900,120)

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathew"):
		body.global_position=target_position
		
