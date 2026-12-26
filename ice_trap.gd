extends Area2D
@export var damage:int=1
@export var telegraph_time:float=0.45
@export var active_time:float=0.4
@export var cooldown_time:float=1.2
@onready var visual:ColorRect=$ColorRect
var is_triggered:bool=false
var spikes_up:bool=false
func _ready()->void:
	body_entered.connect(_on_body_entered)
func _on_body_entered(body:Node)->void:
	if not (body.is_in_group("player")or body.name.to_lower().contains("player")):
		return
	if spikes_up and body.has_method("take_damage"):
		body.take_damage(damage)
	elif not is_triggered:
		_trigger_trap()
func _trigger_trap()->void:
	is_triggered=true
	visual.color=Color("#80e5ff")
	await get_tree().create_timer(telegraph_time).timeout
	spikes_up=true
	visual.color=Color("#ffffff")
	for body in get_overlapping_bodies():
		if (body.is_in_group("player") or body.name.to_lower().contains("player"))and body.has_method("take_damage"):
			body.take_damage(damage)
			await get_tree().create_timer(active_time).timeout
			spikes_up=false
			visual.color=Color("#1a2639")
			await get_tree().create_timer(cooldown_time).timeout
			visual.color=Color("#2b4c7e")
			is_triggered=false
