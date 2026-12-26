extends Area2D
@export var clue_id:StringName=&"mystery_clue"
var claimed:bool=false
func _ready()->void:
	body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node)->void:
	if claimed or not body.is_in_group("player"):
		return
	claimed=true
	ClueRegistery.add_clue(str(clue_id))
	queue_free()
