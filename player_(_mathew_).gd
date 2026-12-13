extends CharacterBody2D

@export var move_speed:float =180.0
@export var acceleration: float =1200.0
@export var friction: float =1000.0

func _physics_process(delta: float) -> void:
		var input_vector := Input.get_vector("ui_left","ui_right","ui_up","ui_down")
		if input_vector !=Vector2.ZERO:
			velocity= velocity.move_toward(input_vector * move_speed , acceleration * delta)
		else:
			velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

		move_and_slide()
