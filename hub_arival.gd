extends Area2D

var arrived=false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if not body.name.contains("mathew"):
		return
		if not arrived:
			arrived=true
			print("back at hub")
		else:
			print("at hub again")
