extends Area2D
@export var shrine_id:String="coldhall_shrine_1"
@export var hp_bonus:int=20
@export var atk_bonus:int=5
var used:bool=false
func _ready()->void:
	used=SaveManager.get_flag(shrine_id)
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	if used:
		modulate=Color(0.5,0.5,0.5)
func _on_body_entered(body:Node2D)->void:
	if used or not body.is_in_group("player"):
		return
		used=true
		SaveManager.data["max_hp_bonus"]+=hp_bonus
		SaveManager.data["attack_bonus"]+=atk_bonus
		SaveManager.set_flag(shrine_id,true)
		SaveManager.save_game(get_tree().current_scene.scene_file_path)
		if body.has_method("apply_upgrades"):
			body.apply_upgrades()
			modulate=Color(0.5,0.5,0.5)
			print("shrine claimed")
