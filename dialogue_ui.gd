extends CanvasLayer

@onready var box:NinePatchRect=$box
@onready var title_label:Label=$"box/title label"
@onready var body_label:Label=$"box/body label"

@export var total_clues_needed:int=2

var discovered_clues:Dictionary={}
var ending_reached:bool=false
var showing_ending:bool=false

func _ready()->void:
	box.visible=false
	
func show_clue(clue_id:String,clue_title:String,clue_text:String)-> void:
	if ending_reached:
		show_ending()
		return
		
	if not discovered_clues.has(clue_id):
		discovered_clues[clue_id]=true
		
	var count:=discovered_clues.size()
	title_label.text="%s(%d/%d)"%[clue_title,count,total_clues_needed]
	body_label.text=clue_text
	box.visible=true
	
	if count >=total_clues_needed:
		ending_reached =true
		
func show_ending()-> void:
		showing_ending=true
		title_label.text="ENDING - ALL CLUES FOUND"
		body_label.text = "mathew pieced the crypt together.[enter]to close | [R] to replay"
		box.visible = true
func hide_dialogue()->void:
			box.visible=false
			showing_ending=false
func _input(event:InputEvent)->void:
			if box.visible and event.is_action_pressed("ui_accept"):
				if ending_reached and not showing_ending:
					show_ending()
			else:
				hide_dialogue()
				get_viewport().set_input_as_handled()
				return
				
			if ending_reached and event is InputEventKey and event.pressed and not event.keycode ==KEY_R:
				discovered_clues.clear()
				ending_reached=false
				hide_dialogue()
				get_viewport().set_input_as_handled()
				
				
	
		


func _on_completion_shrine_shrine_completed() -> void:
	pass # Replace with function body.
