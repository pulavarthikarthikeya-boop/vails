extends Label

func _process(_delta):
	text="clues:"+str(GameState.collected_clues.size())
	
