extends Area2D

@export var controller_path:NodePath

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathew"):
		if controller_path!=NodePath(""):
			var ctrl=get_node_or_null(controller_path)
			if ctrl!=null:
				ctrl.current_order.clear()
				ctrl.solved=false
				print("sequence reset")
