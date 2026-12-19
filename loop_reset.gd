class_name LoopReset
extends Area2D

signal loop_reset_triggered

@export var shrine:Area2D
@export var hub:Area2D
@export var reward:Area2D
@export var gate:StaticBody2D
@export var cooldown: float=0.0

var _cooling: bool = false

func _ready()->void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node2D)->void:
	if _cooling or not _is_player(body):
		return
		
	_cooling=true
	_reset_loop()
	loop_reset_triggered.emit()
	print("loop reset")
	
	if cooldown>0.0 and get_tree()!=null:
		await get_tree().create_timer(cooldown).timeout
	if  is_inside_tree():
		_cooling=false
		
func _is_player(body:Node2D)->bool:
	if body==null:
		return false
	return body.is_in_group("player") or body.name.contains("mathew")
	
func _reset_loop() -> void:
	if shrine!=null:
		if shrine.has_method("reset_state"):
			shrine.reset_state()
		elif "arrived"in hub:
			hub.arrived=false
			
		if reward!=null:
			if reward.has_method("reset_state"):
				reward.reset_state()
			elif"claimed"in reward:
					reward.claimed=false
			elif"done"in reward:
						reward.done=false
						
						if gate!=null:
							if gate.has_method("close_gate"):
								gate.close_gate()
							elif gate.has_node("CollisionShape2D"):
									gate.get_node("CollisionShape2D").set_deferred("disabled",false)
									gate.visible=true
	
