extends StaticBody2D
@export var required_clue_id:String="clue_03"
func _process(_delta:float)->void:
	if ClueRegistery!=null and ClueRegistery.has_clue(required_clue_id):
		queue_free()
		
