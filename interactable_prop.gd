extends StaticBody2D

@onready var interact_range:Area2D=$"interact range"
@onready var prompt_label:Label=$"prompt lable"

var _player_in_range:bool=false
var _inspected:bool=false

@export var clue_id:String=""
@export var clue_title:String="Clue"
@export_multiline var clue_text:String="A strange marking."
@export_multiline var after_text:String="you already noted this clue."

@export var dialogue_ui_path:NodePath=NodePath("../dialogueUI")
@export var highlight_color:Color=Color(1.25,1.25,1.1,1.0)
@export var is_npc:bool=false
@export var npc_name:String=""
@export_multiline var line_0:String=""
@export_multiline var line_mid:String=""
@export_multiline var line_all:String=""
@onready var dialogue_ui=get_node_or_null(dialogue_ui_path)
func _ready()->void:
	if prompt_label:
		prompt_label.visible=false
	if interact_range:
		interact_range.position=Vector2.ZERO
		interact_range.body_entered.connect(_on_interact_range_body_entered)
		interact_range.body_exited.connect(_on_interact_range_body_exited)
func _unhandled_input(event: InputEvent) -> void:
	if not _player_in_range:
		return
		if dialogue_ui and dialogue_ui._is_open:
			return
	if event.is_action_pressed("ui_accept"):
		print("enter pressed",name,_player_in_range,dialogue_ui)
		if _player_in_range and event.is_action_pressed("ui_accept"):
			print("mathew interacted with:",name)
			if dialogue_ui and dialogue_ui.has_method("show_line"):
				if is_npc:
					var c=ClueRegistery.get_clue_count()
					var msg=line_0 if c==0 else(line_all if c>=3 else line_mid)
					dialogue_ui.show_line(npc_name,msg)
				else:
					if clue_id!="" and ClueRegistery.has_method("add_clue"):
						ClueRegistery.add_clue(clue_id)
					var text=after_text if _inspected else clue_text
					_inspected=true
					dialogue_ui.show_line(clue_title,text)
				get_viewport().set_input_as_handled()
				
func _on_interact_range_body_exited(body:Node2D)->void:
	if body is CharacterBody2D:
		_player_in_range=false
		if prompt_label!=null:
			prompt_label.visible=false
		modulate=Color.WHITE
			
func _on_interact_range_body_entered(body:Node2D)->void:
	if body is CharacterBody2D:
		_player_in_range=true
		if prompt_label!=null:
			prompt_label.visible=true
		modulate=highlight_color
			
