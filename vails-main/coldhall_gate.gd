extends Area2D
func _ready()->void:
	visible=false
	monitoring=false
	var boss:=get_parent().get_node_or_null("CryptBoss")
	if boss and boss.has_signal("boss_defeated"):
		boss.connect("boss_defeated",open_gate)
	else:
		print("WARNING: CryptBoss or boss_defeated missing")
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
func open_gate()->void:
	visible=true
	set_deferred("monitoring",true)
	print("coldhall gate unlocked!")
func _on_body_entered(body:Node2D)->void:
	if body.is_in_group("player"):
		get_tree().call_deferred("change_scene_to_file","res://coldhall.tscn")
