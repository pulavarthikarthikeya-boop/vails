extends CharacterBody2D
@export var speed:float=120.0
@export var attack_damage:int=1
@export var attack_duration:float=0.12
@export var attack_cooldown:float=0.25
@export var attack_offset:float=14.0
@export var max_hp:int=5
@export var invincible_time:float=0.8
@onready var sprite:Sprite2D=$Sprite2D
@onready var base_sprite_y:float=sprite.position.y
@onready var attack_hitbox:Area2D=$AttackHitbox
@onready var attack_shape:CollisionShape2D=$AttackHitbox/CollisionShape2D
@onready var slash_visual:ColorRect=$AttackHitbox/SlashVisual
@onready var hp_bar:ProgressBar=$HUD/HPBar
@onready var status_label:Label=$HUD/StatusLabel
var walk_time:float=0.0
var facing:Vector2=Vector2.RIGHT
var can_attack:bool=true
var hp:int
var is_invincible:bool=false
var knockback:Vector2=Vector2.ZERO
var endurance_broken:bool=false
var base_max_hp:int=0
var base_attack_damage:int=0
func _ready()->void:
	base_max_hp=max_hp
	base_attack_damage=attack_damage
	hp=max_hp
	apply_upgrades()
	status_label.text="ENDURANCE SHIELD :FULL"
	status_label.modulate=Color.WHITE
	add_to_group("player")
	attack_shape.disabled=true
	slash_visual.visible=false
	if not attack_hitbox.body_entered.is_connected(_on_attack_hitbox_body_entered):
		attack_hitbox.body_entered.connect(_on_attack_hitbox_body_entered)
func _physics_process(delta:float)->void:
	var direction:=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	knockback=knockback.move_toward(Vector2.ZERO,600.0*delta)
	velocity=direction*speed+knockback
	move_and_slide()
	if direction!=Vector2.ZERO:
		facing=direction.normalized()
		walk_time+=delta*14.0
		sprite.position.y=base_sprite_y-abs(sin(walk_time))*1.5
	else:
		walk_time=0.0
		sprite.position.y=move_toward(sprite.position.y,base_sprite_y,delta*20.0)
	if direction.x<0.0:
		sprite.flip_h=true
	elif direction.x>0.0:
		sprite.flip_h=false
	if Input.is_action_just_pressed("attack") and can_attack:
		_perform_slash()
func _perform_slash()->void:
	can_attack=false
	var aim_dir:=(get_global_mouse_position()-global_position).normalized()
	if aim_dir!=Vector2.ZERO:
		facing=aim_dir
		sprite.flip_h=aim_dir.x<0.0
	var base_angle:=facing.angle()
	attack_hitbox.position=Vector2.ZERO
	attack_hitbox.rotation=base_angle-0.75
	attack_shape.disabled=false
	slash_visual.visible=true
	slash_visual.modulate.a=1.0
	var tween:=create_tween().set_parallel(true)
	tween.tween_property(attack_hitbox,"rotation",base_angle+0.75,attack_duration)
	tween.tween_property(slash_visual,"modulate:a",0.0,attack_duration)
	await tween.finished
	attack_shape.disabled=true
	slash_visual.visible=false
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack=true
func _on_attack_hitbox_body_entered(body:Node2D)->void:
	if body==self:
		return
	if body.has_method("take_damage"):
		body.take_damage(attack_damage,global_position)
		print("Hit:",body.name)
func take_damage(amount:int,from_pos:Vector2=global_position)->void:
	if is_invincible:
		return
	hp=maxi(hp-amount,0)
	hp_bar.value=hp
	print("Mathew HP:",hp)
	is_invincible=true
	knockback=(global_position-from_pos).normalized()*180.0
	_hurt_flash()
	if hp<=0:
		print("Mathew defeated!")
		get_tree().call_deferred("reload_current_scene")
		return
	await get_tree().create_timer(invincible_time).timeout
	if is_instance_valid(self):
		is_invincible=false
func _hurt_flash()->void:
	modulate=Color(1,0.3,0.3,1)
	await get_tree().create_timer(0.12).timeout
	if is_instance_valid(self):
		modulate=Color.WHITE
func break_endurance(from_pos:Vector2=global_position)->void:
	if is_invincible:
		return
	if not endurance_broken:
		endurance_broken=true
		status_label.text="ENDURANCE BROKEN"
		status_label.modulate=Color(1,0.25,0.25,1)
		take_damage(2,from_pos)
	else:
		take_damage(1,from_pos)
func apply_upgrades()->void:
	var bonus_hp:int=int(SaveManager.data.get("max_hp_bonus",0))
	var bonus_attack:int=int(SaveManager.data.get("attack_bonus",0))
	var previous_max_hp:int=max_hp
	max_hp=base_max_hp+bonus_hp
	attack_damage=base_attack_damage+bonus_attack
	if max_hp>previous_max_hp:
		hp+=max_hp-previous_max_hp
	if hp>max_hp:
		hp=max_hp
		
