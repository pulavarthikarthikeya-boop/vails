extends CharacterBody2D
@export var speed:float=55.0
@export var max_hp:int=3
@export var chase_range:float=180.0
@export var contact_damage:int=1
@export var knockback_force:float=180.0
var hp:int
var knockback:Vector2=Vector2.ZERO
var player:Node2D=null
func _ready()->void:
	hp=max_hp
	add_to_group("enemies")
	player=_find_player()
func _physics_process(delta: float) -> void:
	if player==null:
		player=_find_player()
	var move_vel:=Vector2.ZERO
	if player!=null:
		var to_player:=player.global_position-global_position
		if to_player.length()<=chase_range:
			move_vel=to_player.normalized()*speed
	knockback=knockback.move_toward(Vector2.ZERO,600.0*delta)
	velocity=move_vel+knockback
	move_and_slide()
	for i in get_slide_collision_count():
		var collider:=get_slide_collision(i).get_collider()
		if player!=null and collider ==player and collider.has_method("take_damage"):
			collider.take_damage(contact_damage,global_position) 
func take_damage(amount:int,from_pos:Vector2=global_position)->void:
	hp-=amount
	knockback=(global_position-from_pos).normalized()*knockback_force
	_hit_flash()
	if hp<=0:
		queue_free()
func _hit_flash()->void:
	modulate=Color(3,3,3,1)
	await get_tree().create_timer(0.08).timeout
	if is_instance_valid(self):
		modulate=Color.WHITE
func _find_player()->Node2D:
	for node in get_tree().get_nodes_in_group("player"):
		if node is Node2D:
			return node
	return get_tree().current_scene.find_child("*mathew*",true,false) as Node2D
