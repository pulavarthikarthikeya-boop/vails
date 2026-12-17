class_name HubArrival
extends Area2D

signal hub_reached

var arrived:bool=false

func _ready()->void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
		
func _on_body_entered(body:Node2D)->void:
	if arrived or not _is_player(body):
		return
		
		arrived=true
		hub_reached.emit()
		print("hub arrival")
		
func reset_state()->void:
	arrived=false
	

		
func _is_player(body:Node2D)->bool:
	if body==null:
		return false
	return body.is_in_group("player")or body.name.contains("mathew")
