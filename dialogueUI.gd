class_name DialogueUI
extends CanvasLayer

signal dialogue_opened
signal dialogue_closed

@onready var panel:Control=$box
@onready var speaker_label:Label=$"box/title label"
@onready var text_label:Label=$"box/body label"
@onready var choices:Control=$box/choices
@onready var leave_btn:Button=$box/choices/leave_btn
@onready var break_btn:Button=$box/choices/break_btn

@export var char_delay:float=0.02

var _lines:Array=[]
var _index:int=0
var _is_open:bool=false
var _show_choices_at_end:bool=false
var type_tween:Tween=null
var is_typing:bool=false

func _ready()->void:
	leave_btn.pressed.connect(_on_leave_pressed)
	break_btn.pressed.connect(_on_break_pressed)
	close_dialogue()
	
func show_lines(speaker:String,lines:Array)->void:
	if lines.is_empty():
		return
	_lines=lines
	_index=0
	_is_open=true
	choices.visible=false
	if speaker_label!=null:
		speaker_label.text=speaker
		speaker_label.visible=not speaker.is_empty()
	if panel!=null:
		panel.visible=true
	visible=true
	_update_text()
	dialogue_opened.emit()
	
func show_line(speaker:String,text:String)->void:
	show_lines(speaker,[text])

func advance_dialogue()->void:
	if not _is_open or choices.visible:
		return
	if is_typing:
			_finish_typewritter()
			return
	_index +=1
	if _index< _lines.size():
				_update_text()
	elif _show_choices_at_end:
		choices.visible=true
	else:
		close_dialogue()
					
func close_dialogue()->void:
	_finish_typewritter()
	_is_open=false
	_show_choices_at_end=false
	_lines.clear()
	_index=0
	choices.visible=false
	if panel!=null:
		panel.visible=false
	visible=false
	dialogue_closed.emit()
	
func _update_text()->void:
	if text_label!=null and _index < _lines.size():
		_start_typewritter(str(_lines[_index]))

func _start_typewritter(text:String)->void:
	if type_tween!=null and type_tween.is_valid():
		type_tween.kill()
	text_label.text=text
	text_label.visible_ratio=0.0
	if text.is_empty():
		text_label.visible_ratio=1.0
		is_typing=false
		return
	is_typing=true
	var dur:float=clampf(text.length()* char_delay,0.1,3.5)
	type_tween=create_tween()
	type_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	type_tween.tween_property(text_label,"visible_ratio",1.0,dur)
	
	type_tween.finished.connect(_on_typewritter_done)
	
func _finish_typewritter()->void:
	if type_tween!=null and type_tween.is_valid():
		type_tween.kill()
	if text_label!=null:
		text_label.visible_ratio=1.0
	is_typing=false
	
func _on_typewritter_done()->void:
	is_typing=false
	
func _unhandled_input(event:InputEvent)->void:
	if not _is_open or choices .visible:
		return
	if event.is_action_pressed("ui_accept"):
		advance_dialogue()
		get_viewport().set_input_as_handled()
	if event.is_action_pressed("ui_cancel"):
		close_dialogue()
		get_viewport().set_input_as_handled()
		
func _on_completion_shrine_shrine_completed()->void:
	_show_choices_at_end=true
	show_lines("",[
		"the archive was never a prison.It was a warning...",
		"the archivest gave everything to keep the truth buried.",
		"mathew, the choice is yours alone..."
	])
		
func _on_leave_pressed()->void:
	close_dialogue()
	SaveManager.set_flag("ending_break",false)
	SaveManager.save_game("res://ending.tscn")
	get_tree().call_deferred("change_scene_to_file","res://ending.tscn")
	
func _on_break_pressed()->void:
	close_dialogue()
	SaveManager.set_flag("ending_break",true)
	SaveManager.save_game("res://ending.tscn")
	get_tree().call_deferred("change_scene_to_file","res://ending.tscn")
	
	
