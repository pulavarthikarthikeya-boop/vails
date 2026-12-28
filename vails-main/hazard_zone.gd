extends Area2D
@export var patrol_offset:Vector2=Vector2.ZERO
@export var patrol_speed:float=80.0
var _start_pos:Vector2
var _moving_to_end:bool=true
func _ready()->void:
	_start_pos=global_position
	body_entered.connect(_on_body_entered)
func _physics_process(delta: float) -> void:
	if patrol_offset==Vector2.ZERO:
		return
	var target=_start_pos+patrol_offset if _moving_to_end else _start_pos
	global_position=global_position.move_toward(target,patrol_speed*delta)
	if global_position.distance_to(target)<2.0:
		_moving_to_end=not _moving_to_end
func _on_body_entered(body:Node2D)->void:
	if body is CharacterBody2D:
		print("hit by:",name)
		get_tree().call_deferred("reload_current_scene")
		
