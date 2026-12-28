extends CharacterBody2D
@export var push_speed:float=70.0
@export var friction:float=600.0
func _ready() -> void:
	motion_mode=CharacterBody2D.MOTION_MODE_FLOATING
	add_to_group("pushable")
func _physics_process(delta: float) -> void:
	move_and_slide()
	velocity=velocity.move_toward(Vector2.ZERO,friction*delta)
func push(direction:Vector2)->void:
	if direction==Vector2.ZERO:
		return
	velocity=direction.normalized()*push_speed
