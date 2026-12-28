extends Area2D
signal plate_state_changed(plate:Area2D,pressed:bool)
@export var gate_id:String="coldhall_gate_1"
@export var stay_pressed:bool=true
var is_pressed:bool=false
var bodies_on_plate:Array[Node2D]=[]
func _ready()->void:
	add_to_group("pressure_plate")
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	if not body_exited.is_connected(_on_body_exited):
		body_exited.connect(_on_body_exited)
	if stay_pressed and SaveManager.get_flag(gate_id):
		is_pressed=true
		_update_visual()
func _on_body_entered(body:Node2D)->void:
	if not (body.is_in_group("player")or body.is_in_group("pushable")):
		return
	if not bodies_on_plate.has(body):
		bodies_on_plate.append(body)
	if not is_pressed:
		is_pressed=true
		_update_visual()
		plate_state_changed.emit(self,true)
		print("plate pressed:", name)
func _on_body_exited(body:Node2D)->void:
	bodies_on_plate.erase(body)
	if stay_pressed:
		return
	if bodies_on_plate.is_empty() and is_pressed:
		is_pressed=false
		_update_visual()
		plate_state_changed.emit(self,false)
		print("plate released:",name)
		 
