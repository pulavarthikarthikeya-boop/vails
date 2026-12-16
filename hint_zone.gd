extends Area2D
@export var hint_text="try hitting the switches in order or check both the notes first !"

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathew"):
		print("hint:"+hint_text)
