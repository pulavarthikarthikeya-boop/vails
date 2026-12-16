extends StaticBody2D

@onready var interact_range:Area2D=$"interact range"
@onready var prompt_label:Label=$"prompt lable"

var _player_in_range:bool=false

@export var clue_id:String=""
@export var clue_title:String="Clue"
@export_multiline var clue_text:String="A strange marking."
@export var dialogue_ui_path:NodePath=NodePath("../dialogueUI")
@export var highlight_color:Color=Color(1.25,1.25,1.1,1.0)

@onready var dialogue_ui=get_node_or_null(dialogue_ui_path)

func _input(event:InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		print("enter pressed",name,_player_in_range,dialogue_ui)
		if _player_in_range and event.is_action_pressed("ui_accept"):
			print("mathew interacted with:",name)
			if dialogue_ui and dialogue_ui.has_method("show_clue"):
				var id:=clue_id if clue_id!=""else String(name)
				dialogue_ui.show_clue(id,clue_title,clue_text)
				get_viewport().set_inputs_as_handled()
				
func _on_interact_range_body_exited(body:Node2D)->void:
	if body is CharacterBody2D:
		_player_in_range=false
		if prompt_label!=null:
			prompt_label.visible=false
		modulate=Color.WHITE
			
