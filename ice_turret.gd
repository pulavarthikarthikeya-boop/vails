extends StaticBody2D
@export var bolt_scene:PackedScene=preload("res://veilbolt.tscn")
@export var fire_direction:Vector2=Vector2.RIGHT
@export var fire_interval:float=1.8
@export var start_delay:float=0.0
@onready var visual:ColorRect=$ColorRect
var timer:float=0.0
var started:bool=false
func _ready()->void:
	if start_delay>0.0:
		await get_tree().create_timer(start_delay).timeout
	started=true
func _physics_process(delta:float)->void:
	if not started:
		return
	timer-=delta
	if timer<=0.0:
		_shoot()
		timer=fire_interval
func _shoot()->void:
	if not bolt_scene:
		return
	var dir=fire_direction.normalized()
	var bolt=bolt_scene.instantiate()
	bolt.global_position=global_position+dir*16.0
	bolt.direction=dir
	get_parent().add_child(bolt)
	visual.color=Color("#b3f0ff")
	await get_tree().create_timer(0.1).timeout
	if is_instance_valid(self):
			visual.color=Color("#4d6b99")
