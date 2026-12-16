extends StaticBody2D

@export var switch_node_path:NodePath
func _process(_delta):
	if switch_node_path!=NodePath(""):
			var switch_node=get_node_or_null(switch_node_path)
			if switch_node!=null and switch_node.activated:
				queue_free()
				
			
			
