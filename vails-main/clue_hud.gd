extends CanvasLayer
@export var clue_label:Label
func _ready()->void:
	if clue_label==null:
		clue_label=get_node_or_null("clue label")as Label
	if clue_label==null:
		push_warning("clue_hud:clue_label is missing")
	if not ClueRegistery.clue_added.is_connected(_on_clue_added):
		ClueRegistery.clue_added.connect(_on_clue_added)
	if not ClueRegistery.clues_reset.is_connected(_refresh_hud):
		ClueRegistery.clues_reset.connect(_refresh_hud)
	_refresh_hud()
func _on_clue_added(_clue_id:String,_total_count:int)->void:
	_refresh_hud()
func _refresh_hud()->void:
	if clue_label==null or ClueRegistery==null:
		return
	clue_label.text="Clues:%d/3"%ClueRegistery.get_clue_count()
		
	
