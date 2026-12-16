extends StaticBody2D

@export var controller_path:NodePath

func _process(_delta):
	if controller_path!=NodePath(""):
		var ctrl=get_node_or_null(controller_path)
		if ctrl!=null and ctrl.solved:
			queue_free()
