extends Node

@export var correct_order:Array[String]=["s1","s2","s3"]
var current_input:Array[String]=[]
var solved=false

func press_switch(id: String):
	if solved:
		return
		current_input.append(id)
		if current_input==correct_order:
			solved=true
			print("sequence solved ! ")
		elif current_input.size() >=correct_order.size():
				current_input.clear()
				print("wrong order reset ! ")
				
