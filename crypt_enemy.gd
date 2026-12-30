extends CharacterBody2D
@export var speed:float=60.0
@export var max_hp:int=4
@export var attack_range:float=28.0
@export var attack_cooldown:float=1.0
@export var damage:int=1
@onready var visual:ColorRect=get_node_or_null("ColorRect")as ColorRect
var hp:int
var player:Node2D=null
var can_attack:bool=true
var knockback:Vector2=Vector2.ZERO
func _ready()->void:
	hp=max_hp
	add_to_group("enemies")
	_find_player()
func _find_player()->void:
	var players=get_tree().get_nodes_in_group("player")
	if players.size()>0:
		player=players[0]
	else:
		player=get_parent().get_node_or_null("Player ( mathew )")
func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		_find_player()
		return
	var to_player=player.global_position-global_position
	var dist= to_player.length()
	var dir = to_player.normalized()
	velocity=dir*speed+knockback
	knockback=knockback.move_toward(Vector2.ZERO,400.0*delta)
	move_and_slide()
	if dist<=attack_range and can_attack:
		_attack()
func _attack()->void:
	can_attack=false
	if is_instance_valid(player)and player.has_method("take_damage"):
			player.take_damage(damage)
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack=true
func take_damage(amount:int,from_pos:Vector2=global_position)->void:
	hp=-amount
	knockback=(global_position-from_pos).normalized()*150.0
	if hp<=0:
		queue_free()
		return
	modulate=Color(1.0,0.35,0.35)
	await get_tree().create_timer(0.88).timeout
	if is_instance_valid(self):
		modulate=Color.WHITE
		
