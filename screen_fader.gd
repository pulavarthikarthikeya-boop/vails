extends CanvasLayer
var rect:ColorRect
var is_fading:bool=false

func _ready()->void:
	layer=100
	process_mode=Node.PROCESS_MODE_ALWAYS
	rect=ColorRect.new()
	rect.color=Color(0,0,0,1)
	rect.modulate.a=0.0
	rect.mouse_filter=Control.MOUSE_FILTER_IGNORE
	add_child(rect)
	rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
func fade_to_scene(scene_path:String,duration:float=0.25)->void:
	if is_fading or scene_path=="":
		return
	is_fading=true
	rect.mouse_filter=Control.MOUSE_FILTER_STOP
	var out_tween=create_tween()
	out_tween.tween_property(rect,"modulate:a",1.0,duration)
	await out_tween.finished
	get_tree().paused=false
	get_tree().change_scene_to_file(scene_path)
	await get_tree().process_frame
	var in_tween=create_tween()
	in_tween.tween_property(rect,"modulate:a",0.0,duration)
	await in_tween.finished
	rect.mouse_filter=Control.MOUSE_FILTER_IGNORE
	is_fading=false
