class_name SequenceController
extends Node

signal sequence_completed
signal sequence_failed
signal sequence_reset

@export var required_sequence:Array[StringName]=[]
@export var reset_on_wrong_input:bool=true
@export var target_gate:Node2D

var current_step:int=0
var completed:bool=false

func register_input(id:StringName)->void:
	if completed or required_sequence.is_empty():
		return
		
		if id==required_sequence[current_step]:
			current_step+=1
			if current_step >=required_sequence.size():
				completed=true
				sequence_completed.emit()
				if target_gate!=null and target_gate.has_method("open_gate"):
					target_gate.open_gate()
			else:
				sequence_failed.emit()
				if reset_on_wrong_input:
					current_step=0
					completed=false
					sequence_reset.emit()
