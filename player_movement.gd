extends CharacterBody2D
@export var move_speed:float=100.0
@export var acceleration:float=900.0
@export var friction:float=1100.0
func _physics_process(delta: float) -> void:
	var input_dir:Vector2=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	var target_velocity:Vector2=input_dir.normalized()*move_speed
	var rate:float=acceleration if input_dir!=Vector2.ZERO else friction
	velocity=velocity.move_toward(target_velocity,rate*delta)
	move_and_slide()
	
