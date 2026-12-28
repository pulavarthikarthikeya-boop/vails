extends Area2D
@export var next_scene_path:String="res://veil_sanctum.tscn"
var is_exiting:bool=false
func _ready()->void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node2D)->void:
	if is_exiting:
		return
	if not body.is_in_group("player"):
		return
	is_exiting=true
	get_tree().call_deferred("change_scene_to_file",next_scene_path)
	
