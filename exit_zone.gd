extends Area2D
@export var required_clue_id:String="note_02"
@export_file("*.tscn")var target_scene:String="res://the_crypt_world.tscn"
@export var locked_message:String="still missing a clue before leaving this spot."
@export var unlocked_message:String="entering the crypt..."
var _teleporting:bool=false
func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node2D)->void:
	if _teleporting or not body.is_in_group("player"):
		return
	if ClueRegistery.has_clue(required_clue_id):
		if not ResourceLoader.exists(target_scene):
				push_error("scnene not found:"+target_scene)
				return
		_teleporting=true
		print(unlocked_message)
		SaveManager.save_game(target_scene)
		get_tree().call_deferred("change_scene_to_file",target_scene)
	else:
		print(locked_message)
