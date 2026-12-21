extends Area2D
@export var clue_id:String="clue_03"
@export var required_clue:String="clue_02"
var _collected:bool=false
func _ready()->void:
	monitoring=true
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node)->void:
	if _collected or body==null:
		return
	if not body.name.to_lower()	.contains("mathew"):
		return
	if ClueRegistery==null:
		push_error("hidden_clue:ClueRegistery missing")
		return
	if ClueRegistery.has_clue(required_clue):
		_collected=true
		if not ClueRegistery.has_clue(clue_id):
			ClueRegistery.add_clue(clue_id)
		print("hidden clue found:"+clue_id)
		GameState.add_clue("clue_03")
		set_deferred("monitoring",false)
		hide()
	else:
		print("something feels missing here")
