class_name RewardGate
extends StaticBody2D

@export var collision_shape:CollisionShape2D
@export var visual_node:CanvasItem

var is_open:bool=false

func _ready() ->void:
	if collision_shape==null:
		collision_shape=get_node_or_null("CollisionShape2D") as CollisionShape2D
	if visual_node==null:
		visual_node=get_node_or_null("ColorRect") as CanvasItem
		_apply_state()
		
func open_gate()->void:
	if is_open:
		return
		is_open=true
		_apply_state()
		
func close_gate()->void:
	if not is_open:
		return
		is_open=false
		_apply_state()
		
func _apply_state()->void:
	if collision_shape!=null:
		collision_shape.set_deffered("disabled",is_open)
	if visual_node!=null:
		visual_node.visible=not is_open
		
