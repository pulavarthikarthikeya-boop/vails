extends CanvasLayer
var fade_rect:ColorRect
var is_fading:bool=false
func _ready() -> void:
	layer=100
	process_mode=Node.PROCESS_MODE_ALWAYS
	fade_rect=ColorRect.new()
	fade_rect.color=Color(0.0,0.0,0.0,0.0)
	fade_rect.mouse_filter=Control.MOUSE_FILTER_IGNORE
	fade_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(fade_rect)
func fade_to_scene(target_scene_path:String,duration:float=0.35)->void:
	if  is_fading:
		return
	if target_scene_path==""or not ResourceLoader.exists(target_scene_path):
		print("Invalid scene path:",target_scene_path)
		return
	is_fading=true
	fade_rect.mouse_filter=Control.MOUSE_FILTER_STOP
	get_tree().paused=false
	var fade_out:Tween=create_tween()
	fade_out.tween_property(fade_rect,"color:a",1.0,duration)
	await fade_out.finished
	get_tree().change_scene_to_file(target_scene_path)
	await get_tree().process_frame
	var fade_in:Tween=create_tween()
	fade_in.tween_property(fade_rect,"color:a",0.0,duration)
	await fade_in.finished
	fade_rect.mouse_filter=Control.MOUSE_FILTER_IGNORE
	is_fading=false
	
