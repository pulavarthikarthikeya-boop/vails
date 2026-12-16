extends Area2D

@export var note_title="scrap of parchment !"
@export var note_body = "only half the sequence is etched here.check the far cornor before the gate!"

func _on_body_entered(body):
	if body.name.contains("mathew"):
		print(note_title+"-"+note_body)
		
