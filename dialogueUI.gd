class_name DialogueUI
extends CanvasLayer
signal dialogue_opened
signal dialogue_closed
@export var panel:Control
@export var speaker_label:Label
@export var text_label:Label
var _lines:Array=[]
var _index:int=0
var _is_open:bool=false
func _ready()->void:
	close_dialogue()
func show_line(speaker:String,text:String)->void:
	show_lines(speaker,[text])
func show_lines(speaker:String,lines:Array)->void:
	if lines.is_empty():
		return
		_lines=lines
		_index=0
		_is_open=true
	if speaker_label!=null:
		speaker_label.text=speaker
		speaker_label.visible=not speaker.is_empty()
	if panel!=null:
		panel.visible=true
		visible=true
		_update_text()
		dialogue_opened.emit()
func advance_dialogue()->void:
	if not _is_open:
		return
		_index+=1
		if _index<_lines.size():
			_update_text()
		else:
				close_dialogue()
func close_dialogue()->void:
	_is_open=false
	_lines.clear()
	_index=0
	if panel!=null:
		panel.visible=false
		visible=false
		dialogue_closed.emit()
func _update_text()->void:
	if text_label!=null and _index<_lines.size():
		text_label.text=_lines[_index]
func _unhandled_input(event: InputEvent) -> void:
	if not _is_open:
		return
	if event.is_action_pressed("ui_accept"):
		advance_dialogue()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("ui_cancel"):
		close_dialogue()
		get_viewport().set_input_as_handled()
func _on_completion_shrine_shrine_completed()->void:
	show_lines("",["the archive was never a prision.It was a warning.","the archivist gave everything to keep the truth buried.","mathew, the choice is yours. leave the seal intact!"])
	

	
