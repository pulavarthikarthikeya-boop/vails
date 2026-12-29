extends Area2D

@export var required_clue_id: String =""
@export var locked_title:String="Missing Clue"
@export_multiline var locked_text:String="Mathew hasnt found what he needs yett"
@export var unlocked_title: String = "Clue Confirmed"
@export_multiline var unlocked_text:String="mathew already logged this clue"
@export var dialogue_ui_path:NodePath=NodePath("../dialogueUI")

@onready var dialogue_ui = get_node_or_null(dialogue_ui_path)

func _on_body_entered(body:Node2D)->void:
	if not body.is_in_group("player"):
		return
		var found:=false
		if required_clue_id!="":
			found=ClueRegistery.has_clue(required_clue_id)
		var title:=unlocked_title if found else locked_title
		var text:=unlocked_text if found else locked_text
		if dialogue_ui and dialogue_ui.has_method("show_line"):
			dialogue_ui.show_line(title,text)
