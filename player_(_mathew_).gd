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
var is_dead:bool=false
@export var dash_speed:float=280.0
@export var dash_duration:float=0.16
@export var dash_cooldown:float=0.9
@export var push_force:float=60.0
var is_dashing:bool=false
var can_dash:bool=true
var dash_dir:Vector2=Vector2.RIGHT
var last_move_dir:Vector2=Vector2.RIGHT
var dash_fill:ColorRect=null
var flash_tween:Tween=null
var shake_time:float=0.0
var shake_power:float=0.0
var shake_cam:Camera2D=null
var shake_base_offset=Vector2.ZERO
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
	_setup_dash_bar()
func _physics_process(delta:float)->void:
	var direction:=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	knockback=knockback.move_toward(Vector2.ZERO,600.0*delta)
	if is_dashing:
		velocity=dash_dir*dash_speed
	else:
		velocity=direction*speed+knockback
	move_and_slide()
	if direction!=Vector2.ZERO:
		facing=direction.normalized()
		last_move_dir=facing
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
		if get_tree().current_scene and get_tree().current_scene.scene_file_path.ends_with("veil_sanctum.tscn"):
			SaveManager.set_flag("ending_fallen",true)
			get_tree().call_deferred("change_scene_to_file","res://ending.tscn")
			return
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
		
func _setup_dash_bar()->void:
	var bg=ColorRect.new()
	bg.color=Color(0,0,0,0.6)
	bg.size=Vector2(24,3)
	bg.position=Vector2(-12,14)
	add_child(bg)
	dash_fill=ColorRect.new()
	dash_fill.color=Color(0.35,0.85,1.0,1)
	dash_fill.size=Vector2(24,3)
	bg.add_child(dash_fill)
func _unhandled_input(event: InputEvent) -> void:
	if is_dead:
		return
	if InputMap.has_action("dash")and event.is_action_pressed("dash"):
		_start_dash()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode==KEY_SHIFT:
		_start_dash()
func _start_dash()->void:
	if is_dashing or not can_dash or is_dead:
		return
	is_dashing=true
	can_dash=false
	dash_dir=last_move_dir.normalized()
	if dash_dir==Vector2.ZERO:
		dash_dir=Vector2.RIGHT
	modulate=Color(0.7,0.95,1.0,0.75)
	if dash_fill!=null:
		dash_fill.size.x=0.0
		var cd_tween=create_tween()
		cd_tween.tween_property(dash_fill,"size:x",24.0,dash_cooldown)
	await get_tree().create_timer(dash_duration).timeout
	if not is_instance_valid(self)or is_dead:
		return
	is_dashing=false
	modulate=Color(1,1,1,1)
	await get_tree().create_timer(maxf(dash_cooldown-dash_duration,0.05)).timeout
	if is_instance_valid(self):
		can_dash=true
func _trigger_hit_fx(strength:float=3.5,dur:float=0.12,flash:bool=true)->void:
	if flash and sprite!=null:
		if flash_tween!=null and flash_tween.is_valid():
			flash_tween.kill()
		sprite.modulate=Color(1.0,0.35,0.35,1.0)
		flash_tween=create_tween()
		flash_tween.tween_property(sprite,"modulate",Color(1,1,1,1),0.14)
	var cam:Camera2D=get_viewport().get_camera_2d()
	if cam!=null:
		if shake_time<=0.0 or cam!=shake_cam:
			shake_cam=cam
			shake_base_offset=cam.offset
			shake_power=maxf(shake_power,strength)
			shake_time=maxf(shake_time,dur)
