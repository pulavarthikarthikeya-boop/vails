extends Area2D

@export var sign_label="east wing"
@export var sign_line="the air smeels like cold iron and old chalk"
@export var dialogue_ui_path:NodePath=NodePath("../dialogueUI")
@onready var dialogue_ui=get_node_or_null(dialogue_ui_path)
func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.is_in_group("player")or body.name.to_lower().contains("mathew"):
		var ui=dialogue_ui if dialogue_ui!=null else get_tree().current_scene.find_child("dialogueUI",true,false)
		if ui and ui.has_method("show_line"):
			ui.show_line(sign_label,sign_line)
	else:
			print("["+sign_label+"]"+sign_line)
