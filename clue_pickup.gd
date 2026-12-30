extends Area2D
@export var clue_id:String="clue_01"
@export var clue_title:String="the archivists record"
@export var one_shot:bool=true
var _collected:bool=false
func _ready()->void:
	monitoring=true
	if not body_entered.is_connected(_on_body_entered):
		var err:Error=body_entered.connect(_on_body_entered)
		if err!=OK:
			push_error("clue_pickup:connect failed(%s)"% error_string(err))
func _on_body_entered(body:Node)->void:
	if _collected or body==null:
		return
	if not body.name.to_lower().contains("mathew"):
			return
	if ClueRegistery==null:
		push_error("clue_pickup:ClueRegistery missing")
		return
	var id:String=clue_id.strip_edges()
	if id.is_empty():
		push_warning("clue_pickup:empty clue_id on %s"% name)
		return
	_collected=true
	if not ClueRegistery.has_clue(id):
		if not ClueRegistery.add_clue(id):
			_collected=false
			return
	if one_shot:
		set_deferred("monitoring",false)
	var spr:=get_node_or_null("Sprite2D")
	if spr:
		spr.visible=false
	var ui=get_tree().current_scene.find_child("dialogueUI",true,false)
	if ui and ui.has_method("show_line"):
		ui.show_line(clue_title,"Clue logged.")
	else:
		_collected=false
