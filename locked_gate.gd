extends StaticBody2D
@export var gate_id:String="coldhall_gate_1"
var plates:Array[Node]=[]
func _ready()->void:
	if SaveManager.get_flag(gate_id):
		_open(false)
		return
	call_deferred("_link")
func _link()->void:
	for p in get_tree().get_nodes_in_group("pressure_plate"):
		if p.get("gate_id")==gate_id:
			plates.append(p)
			p.connect("plate_state_changed",_check)
		_check()
func _check(_p=null,_on=false)->void:
	if plates.is_empty():
		return
	for p in plates:
		if not p.get("is_pressed"):
			return
	_open(true)
func _open(save:bool)->void:
	visible=false
	var c:=get_node_or_null("CollisionShape2D")
	if c:
		c.set_deferrred("disabled",true)
	if save:
		SaveManager.set_flag(gate_id,true)
		print("gate open")
