class_name CompletionShrine
extends Area2D

signal shrine_completed

var completed:bool=false

func _ready()->void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
		
func _on_body_entered(body:Node2D)->void:
	if completed or not _is_player(body):
		return
		
		completed=true
		shrine_completed.emit()
		print("shrine completed")
		
func reset_state()->void:
	completed=false
	
func _is_player(body:Node2D)->bool:
	if body==null:
		return false
	return body.is_in_group("player") or body.name.contains("mathew")
