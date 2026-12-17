extends StaticBody2D

var is_open=false

func open_gate():
	if is_open:
		return
		is_open=true
		visible=false
		if has_node("CollisionShape2D"):
			$CollisionShape2D.disabled=true
			print("reward gate opened")
			
