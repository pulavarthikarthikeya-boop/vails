extends CharacterBody2D

@export var speed: float = 120.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var base_sprite_y: float= sprite.position.y

var walk_time:float =0.0

func _physics_process(delta:float)->void:
	var direction:=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	velocity = direction*speed
	move_and_slide()
	
	if direction.x <0.0:
		sprite.flip_h=true
	elif direction.x > 0.0:
		sprite.flip_h=false
	
	if direction !=Vector2.ZERO:
		walk_time += delta *14.0
		sprite.position.y = base_sprite_y-abs(sin(walk_time))*1.5
	else:
		walk_time=0.0
		sprite.position.y= move_toward(sprite.position.y,base_sprite_y,delta*20.0)
		
		
		
	
		
