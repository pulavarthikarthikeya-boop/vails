extends CanvasLayer
@export var clue_label:Label
func _ready()->void:
	if clue_label==null:
		clue_label=get_node_or_null("Label")as Label
		_refresh_hud()
		
func _process(_delta:float)->void:
	_refresh_hud()
func _refresh_hud()->void:
	if clue_label!=null:
		clue_label.text="clues"+str(GameState.collected_clues.size())
		
	
