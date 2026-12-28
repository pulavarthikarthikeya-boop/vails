extends Area2D

@export var switch_id= "lever_01"
@export var controller_path:NodePath
var activated = false

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if not activated and body.name.contains("mathew"):
		activated = true
		var ctrl=get_node_or_null(controller_path)
		if ctrl and ctrl.has_method("register_input"):
			ctrl.register_input(StringName(switch_id))
		print("Activated switch:"+switch_id)
		
