extends StaticBody2D

var is_open =false

func open_gate():
	if is_open:
		return
		is_open=true
		hide()
		$CollisionShape2D.set_deferred("disabled",true)
		print("gate open")
		
func close_gate():
	is_open=false
	show()
	$CollisionShape2D.set_deferred("disabled",false)
