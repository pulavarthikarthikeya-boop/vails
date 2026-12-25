extends Area2D
@export var clue_id:StringName=&"mystery_clue"
var claimed:bool=false
func _ready()->void:
	body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node)->void:
	if claimed or not body.is_in_group("player"):
		return
		claimed=true
		if clue_id not in GameState.collected_clues:
			GameState.collected_clues.append(clue_id)
			queue_free()
			
