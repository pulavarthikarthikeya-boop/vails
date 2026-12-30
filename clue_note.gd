extends Area2D
@export var clue_id:String="clue_02"
@export var note_title:String="scrap of parchment"
@export var note_body:String="only half the sequence is etched here. check the far corner."
@export var one_shot:bool=true
var _collected:bool=false
func _ready() -> void:
	monitoring=true
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node)->void:
	if _collected or body==null:
		return
	if not body.name.to_lower().contains("mathew"):
		return
	if not ClueRegistery.has_clue(clue_id):
		_collected=true
		ClueRegistery.add_clue(clue_id)
		var ui:=get_tree().current_scene.find_child("dialogueUI",true,false)
		if ui and ui.has_method("show_line"):
			ui.show_line(note_title,note_body)
		if one_shot:
			set_deferred("monitoring",false)
			queue_free()
		else:
				_collected=false
				
