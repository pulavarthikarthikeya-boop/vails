extends Area2D
@export var clue_id:String="clue_01"
@export var clue_title:String="the final architvest"
@export_multiline var clue_text:String="The final archivest recorded that the crypt was sealed intentionally.nobody was to enter untill all three records were recovered."
var _is_consuming:bool=false
func _ready()->void:
	if not monitoring:
		monitoring=true
	if not body_entered.is_connected(_on_body_entered):
		var err:Error=body_entered.connect(_on_body_entered)
		if err!=OK:
			push_error("clue_pickup.gd: ClueRegistery autoload is unavaliable")
			return
			var normalised_id:String=clue_id.string_edges()
			if normalized_id.is_empty():
				push_warning("clue_pickup.gd:clue_id is empty on %s"%name)
				return
				_is_consuming=true
				if ClueRegistery.has_clue(normalized_id):
					_finish_pickup()
					return
					var added:bool=ClueRegistery.add_clue(normalized_id)
					if not added:
						_is_consuming=false
						return
						_finish_pickup()
func _is_mathew(body:Node)->bool:
return body.name.to_lower().contains("mathew")
func _finished_pickup()->void:
	if one_shot:
		set_deferred("monitoring",false)
		queue_free()
	else:
		_is_consuming=false
