extends CharacterBody2D
signal boss_defeated
@export var speed:float=55.0
@export var max_hp:int=24
@export var contact_damage:int=1
@export var bolt_scene:PackedScene=preload("res://veilbolt.tscn")
@onready var visual:ColorRect=$ColorRect
@onready var boss_bar:ProgressBar=get_node_or_null("BossHUD/BossHPBar")as ProgressBar
@onready var boss_hud:CanvasLayer=get_node_or_null("BossHUD")as CanvasLayer
var hp:int
var phase:int=1
var player:Node2D=null
var is_defeated:bool=false
var is_dashing:bool=false
var dash_dir:Vector2=Vector2.ZERO
var knockback:Vector2=Vector2.ZERO
var shoot_timer:float=1.8
var ring_timer:float=4.5
var dash_timer:float=3.2
func _ready()->void:
	hp=max_hp
	add_to_group("enemies")
	if boss_bar:
		boss_bar.max_value=max_hp
		boss_bar.value=hp
	_find_player()
func _find_player()->void:
	var players=get_tree().get_nodes_in_group("player")
	if players.size()>0:
		player=players[0]
	else:
		player=get_tree().get_node_or_null("Player( mathew )")
func _physics_process(delta: float) -> void:
	if is_defeated:
		return
	if not is_instance_valid(player):
		_find_player()
		return
	var to_player=player.global_position-global_position
	var dir=to_player.normalized()
	if is_dashing:
		velocity=dash_dir*(speed*4.2)
	else:
		var move_speed=speed if phase==1 else speed*1.4
		velocity=dir*move_speed+knockback
		knockback=knockback.move_toward(Vector2.ZERO,400.0*delta)
	move_and_slide()
	shoot_timer-=delta
	if shoot_timer<=0.0 and not is_dashing:
		_fire_bolt(dir)
		shoot_timer=2.0 if phase==1 else 1.2
	if phase==2:
		ring_timer-=delta
		if ring_timer<=0.0:
			_fire_ring(8)
			ring_timer=4.0
	dash_timer-=delta
	if dash_timer<=0.0 and not is_dashing:
		_do_dash(dir)
		dash_timer=3.5
func _fire_bolt(dir:Vector2)->void:
	if not bolt_scene:
		return
	var bolt=bolt_scene.instantiate()
	bolt.global_position=global_position+dir*20.0
	bolt.direction=dir
	get_parent().add_child(bolt)
func _fire_ring(count:int)->void:
	for i in range(count):
		var angle=(TAU/count)*i
		_fire_bolt(Vector2.RIGHT.rotated(angle))
func _do_dash(dir:Vector2)->void:
	is_dashing=true
	dash_dir=dir
	modulate=Color("#ff4fd8")
	await get_tree().create_timer(0.35).timeout
	if not is_instance_valid(self):
			return
	is_dashing=false
	if not is_defeated:
		modulate=Color("#9b30ff") if phase>=2 else Color.WHITE
			
func take_damage(amount:int,from_pos:Vector2=global_position)->void:
	if is_defeated:
		return
	hp-=amount
	knockback=(global_position-from_pos).normalized()*120.0
	if boss_bar:
		boss_bar.value=max(hp,0)
	if hp<=0:
		_die()
		return
	modulate=Color(1.0,0.35,0.35)
	await get_tree().create_timer(0.08).timeout
	if not is_instance_valid(self) or is_defeated:
			return
	modulate=Color("#9b30ff")if phase>=2 else Color.WHITE
	if phase==1 and hp<=max_hp/2:
		phase=2
		modulate=Color("#9b30ff")
		_fire_ring(8)
			
func _die()->void:
	is_defeated=true
	boss_defeated.emit()
	if boss_hud:
		boss_hud.visible=false
	queue_free()
