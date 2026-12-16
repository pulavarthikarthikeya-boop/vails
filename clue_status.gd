extends Area2D

@export var needed_count =2

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathews"):
		var count=GameState.clues.size()
		if count >=needed_count:
			print("all clues ready("+str(count)+"/"+str(needed_count)+")")
		else:
			print("clues found:"+str(count)+"/"+str(needed_count)+")")
