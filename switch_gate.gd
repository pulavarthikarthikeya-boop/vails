class_name SwitchGate
extends StaticBody2D

signal gate_toggled(is_open:bool)

@export var starts_open:bool=false
@export var hide_when_open:bool=true
@export var collision_shape: CollisionShape2D

var is_open:bool=false

func _ready()->void:
	if collision_shape ==null:
		collision_shape=get_node_or_null("CollisionShape2D") as CollisionShape2D
		set_open(starts_open)
		
func set_open(open:bool)->void:
	is_open=open
	if collision_shape!=null:
		collision_shape.set_deferred("disabled",is_open)
		if hide_when_open:
			visible=not is_open
		else:
			visible=true
			gate_toggled.emit(is_open)
			
func open_gate()->void:
	set_open(true)
	
func close_gate()->void:
	set_open(false)

func toggle_gate()->void:
	set_open(not is_open)
	
		
