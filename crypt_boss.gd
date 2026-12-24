extends CharacterBody2D
signal  boss_defeated
@export var speed:float=48.0
@export var max_hp:int=12
@export var attack_range:float=40.0
@export var attack_cooldown:float=1.4
@export var windup_time:float=0.45
@onready var slash_hitbox:Area2D=$SlashHitbox
@onready var slash_shape:CollisionShape2D=$SlashHitbox/CollisionShape2D
@onready var slash_visual:ColorRect=$SlashHitbox/SlashVisual
@onready var boss_bar:ProgressBar=get_node_or_null("BossHUD/BossHPBar")as ProgressBar
var hp:int
var player:Node2D=null
var can_attack:bool=true
var is_attacking:bool=false
var hit_this_swing:bool=false
var knockback:Vector2=Vector2.ZERO
var is_defeated:bool=false
func _ready()->void:
	hp=max_hp
	if boss_bar:
		boss_bar.max_value=max_hp
	else:
		print("WARNING:BossHUD/BossHPBAR not found")
	slash_shape.disabled=true
	slash_visual.visible=false
	player=_find_player()
	slash_hitbox.body_entered.connect(_on_slash_hit)
func _physics_process(delta:float)->void:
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
	can_attack=false
	is_attacking=true
	hit_this_swing=false
	modulate=Color(1,0.5,0.2,1)
	await get_tree().create_timer(windup_time).timeout
	if not is_instance_valid(self):
		return
	modulate=Color.WHITE
	var base_angle:float=dir.angle()
	print("BOSS SWING dir:",dir,"angle:",base_angle)
	slash_hitbox.rotation=base_angle-0.9
	slash_shape.disabled=false
	slash_visual.visible=true
	var tween:Tween=create_tween()
	tween.tween_property(slash_hitbox,"rotation",base_angle+0.9,0.16)
	await tween.finished
	if not is_instance_valid(self):
			return
	slash_shape.disabled=true
	slash_visual.visible=false
	is_attacking=false
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack=true
func _on_slash_hit(body:Node2D)->void:
	print("SLASH HIT:",body.name,"grp:",body.is_in_group("player"),"fn:",body.has_method("break_endurance"))
	if hit_this_swing or body==self:
		return
	if body.is_in_group("player")and body.has_method("break_endurance"):
		hit_this_swing=true
		body.break_endurance(global_position)
func take_damage(amount:int,from_pos:Vector2=global_position)->void:
	if is_defeated:
		return
	hp-=amount
	if boss_bar:
		boss_bar.value=hp
	knockback=(global_position-from_pos).normalized()*80.0
	print("Boss HP:",hp)
	_hit_flash()
	if hp<=0:
		is_defeated=true
		print("boss defeated!")
		set_physics_process(false)
		$CollisionShape2D.set_deferred("disabled",true)
		$SlashHitbox.set_deferred("monitoring",false)
		visible=false
		var hud:CanvasLayer=get_node_or_null("BossHUD")
		if hud:
			hud.visible=false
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
	return get_tree().current_scene.find_child("player")
