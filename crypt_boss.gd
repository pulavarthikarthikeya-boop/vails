extends CharacterBody2D
signal boss_defeated
@export var speed:float=48.0
@export var max_hp:int=12
@export var attack_range:float=40.0
@export var attack_cooldown:float=1.4
@export var windup_time:float=0.45
@onready var slash_hitbox:Area2D=$SlashHitbox
@onready var slash_shape:CollisionShape2D=$SlashHitbox/CollisionShape2D
@onready var boss_bar:ProgressBar=get_node_or_null("BossHUD/BossHPBar")as ProgressBar
@onready var slash_visual:ColorRect=$SlashHitbox/SlashVisual

var hp:int
var player:Node2D=null
var can_attack:bool=true
var is_attacking:bool=false
var hot_this_swing:bool=false
var knockback:Vector2=Vector2.ZERO
var is_defeated:bool=false
var hit_this_swing:bool=false

@export var attack_damage:int=1
@export var phase2_speed_mult:float=1.35
@export var phase2_damage_bonus:int=1
@export var telegraph_time:float=0.45
@export var lunge_speed:float=240.0
@export var lunge_time:float=0.22

var phase:int=1
var is_telegraphing:bool=false
var is_lunging:bool=false
var can_boss_attack:bool=true
var base_modulate:Color=Color(1,1,1,1)

func _ready()->void:
	hp=max_hp
	add_to_group("enemies")
	if boss_bar:
		boss_bar.max_value=max_hp
		boss_bar.value=hp
	else:
		print("WARNING:BossHUD/BossHPBAR not found")
	slash_shape.disabled=true
	slash_visual.visible=false
	player=_find_player()

	slash_hitbox.body_entered.connect(_on_slash_hit)
func _physics_process(delta: float) -> void:
	knockback=knockback.move_toward(Vector2.ZERO,600.0*delta)
	var move_vel:Vector2=Vector2.ZERO
	if player!=null and not is_attacking:
		var to_player:Vector2=player.global_position-global_position
		if to_player.length()<=attack_range and can_attack:
			_start_slash(to_player.normalized())
		elif to_player.length()>attack_range*0.7:
			move_vel=to_player.normalized()*speed
		velocity=move_vel+knockback
		move_and_slide()

func _start_slash(dir:Vector2)->void:
	hit_this_swing=false
	can_attack=false
	is_attacking=true
	modulate=Color(1,0.5,0.2,1)
	await get_tree().create_timer(windup_time).timeout
	if not is_instance_valid(self):
		return
	modulate=base_modulate
	var base_angle:float=dir.angle()
	slash_hitbox.rotation=base_angle-0.9
	slash_shape.set_deferred("disabled",false)
	slash_visual.visible=true
	var tween:Tween=create_tween()
	tween.tween_property(slash_hitbox,"rotation",base_angle+0.9,0.16)
	await tween.finished
	if not is_instance_valid(self):
		return
	slash_shape.set_deferred("disabled",true)
	slash_visual.visible=false
	is_attacking=false
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack=true

func _on_slash_hit(body:Node2D)->void:
	if hit_this_swing or body==self:
		return
		
		
	if body.is_in_group("player") and body.has_method("break_endurance"):
		hit_this_swing=true
		body.break_endurance(global_position)

func take_damage(amount:int,from_pos:Vector2=global_position)->void:
	if is_defeated:
		return
	hp-=amount
	if boss_bar:
		boss_bar.value=hp
	knockback=(global_position-from_pos).normalized()*80.0
	_hit_flash()
	_check_phase2()
	if hp<=0:
		is_defeated=true
		print("boss defeated!")
		set_physics_process(false)
		$CollisionShape2D.set_deferred("disabled",true)
		$SlashHitbox.set_deferred("monitoring",false)
		visible=false
		if boss_bar and boss_bar.get_parent():
			boss_bar.get_parent().visible=false
		boss_defeated.emit()
		
func _hit_flash()->void:
	modulate=Color(3,3,3,1)
	await get_tree().create_timer(0.08).timeout
	if is_instance_valid(self):
		modulate=Color.WHITE
func _find_player()->Node2D:
	for node in get_tree().get_nodes_in_group("player"):
		if node is Node2D:
			return node
	return get_tree().current_scene.find_child("*mathew*",true,false)as Node2D

func _check_phase2()->void:
	if phase>=2 or hp<=0:
		return
	if hp*2<=max_hp:
		phase=2
		speed*=phase2_speed_mult
		attack_damage+=phase2_damage_bonus
		attack_cooldown=maxf(attack_cooldown*0.7,0.65)
		base_modulate=Color(1.0,0.55,0.55,1.0)
		modulate=Color(1,1,1,1)
		var tw=create_tween()

		tw.tween_property(self,"modulate",base_modulate,0.35)
func _telegraph_attack(target_pos:Vector2)->void:
	if is_telegraphing or is_lunging or not can_boss_attack or hp<=0:
		return
	is_telegraphing=true
	can_boss_attack=false
	var dir:Vector2=global_position.direction_to(target_pos)
	if dir==Vector2.ZERO:
		dir=Vector2.RIGHT
	velocity=Vector2.ZERO
	var windup_t:float=telegraph_time*(0.8 if phase>=2 else 1.0)
	var tw=create_tween()
	tw.tween_property(self,"modulate",Color(1.0,0.95,0.25,1.0),windup_t*0.5)
	tw.tween_property(self,"modulate",Color(1.0,0.25,0.2,1.0),windup_t*0.5)
	await get_tree().create_timer(windup_t).timeout
	if not is_instance_valid(self)or hp<=0:
		return
	is_telegraphing=false
	is_lunging=true
	velocity=dir*lunge_speed*(1.2 if phase>=2 else 1.0)
	await get_tree().create_timer(lunge_time).timeout
	if not is_instance_valid(self) or hp<=0:
		return
	is_lunging=false
	velocity=Vector2.ZERO
	modulate=base_modulate
	await get_tree().create_timer(attack_cooldown).timeout
	if is_instance_valid(self):
		can_boss_attack=true
