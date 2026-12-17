class_name SequenceGate
extends StaticBody2D

signal gate_opened
signal gate_closed

@export var starts_open:bool=false
@export var hide_when_open:bool=true
@export var collision_shape:CollisionShape2D

var is_open:bool=false

func _ready()->void:
	if collision_shape==null:
		collision_shape=get_node_or_null("CollisionShape2D")as CollisionShape2D
		if starts_open:
			open_gate()
		else:
			close_gate()

func open_gate()->void:
	is_open=true
	if collision_shape!=null:
		collision_shape.set_deferred("disabled",true)
		if hide_when_open:
			visible=true
			gate_closed.emit()
			
func close_gate()->void:
	is_open=false
	if collision_shape!=null:
		collision_shape.set_deferred("disabled",false)
		visible=true
		gate_closed.emit()
		
			
func reset_state()->void:
	if starts_open:
		open_gate()
	else:
		close_gate()
