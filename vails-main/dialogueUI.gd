class_name DialogueUI
extends CanvasLayer
signal dialogue_opened
signal dialogue_closed
@onready var panel:Control=$box
@onready var speaker_label:	Label=$"box/title label"
@onready var text_label:Label=$"box/body label"
@onready var choices:Control=$box/choices
@onready var leave_btn:Button=$box/choices/leave_btn
@onready var break_btn:Button=$box/choices/break_btn
var  _lines:Array=[]
var _index:int=0
var _is_open:bool=false
var _show_choices_at_end:bool=false
func _ready() -> void:
	leave_btn.pressed.connect(_on_leave_pressed)
	break_btn.pressed.connect(_on_break_pressed)
	close_dialogue()
func show_line(speaker:String,text:String)->void:
	show_lines(speaker,[text])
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
func advance_dialogue()->void:
	if not _is_open or choices.visible:
		return
	_index+=1
	if _index<_lines.size():
		_update_text()
	elif _show_choices_at_end:
		choices.visible=true
	else:
		close_dialogue()
func close_dialogue()->void:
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
	if text_label!=null and _index< _lines.size():
		text_label.text=_lines[_index]
func _unhandled_input(event:InputEvent)->void:
	if not _is_open or choices.visible:
		return
	if event.is_action_pressed("ui_accept"):
		advance_dialogue()
		get_viewport().set_input_as_handled()
	if event.is_action_pressed("ui_cancel"):
		close_dialogue()
		get_viewport().set_input_as_handled()
func _on_completion_shrine_shrine_completed()->void:
	_show_choices_at_end=true
	show_lines("",["the archive was never a prison.It was a warning.","the archivist gave everything gave everything to keep the truth buried.","mathew,the choice is yours only....."])
func _on_leave_pressed()->void:
	_show_choices_at_end=false
	show_lines("ENDING1-THE KEEPER",["you step back and let the seal hold.","some truths are meant to stay buried forver...the archive sleeps on"])
func _on_break_pressed()->void:
	_show_choices_at_end=false
	show_lines("ENDING2-THE UNBOUND",["YOU SHATTER THE SEAL!!.Lights floods the forgoten halls for centuries the warrior has decided !.","whatever wakes up next the world must know whats hidding since then"])
func _start_typewriter(text:String)->void:
	if type_tween!=null and type_tween.is_valid
