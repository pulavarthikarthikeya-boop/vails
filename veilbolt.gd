extends Area2D
@export var speed:float=200.0
@export var damage:int=10
@export var lifetime:float=4.0
var direction:Vector2=Vector2.RIGHT
func _ready()->void:
	body_entered.connect(_on_body_entered)
	await get_tree().create_timer(lifetime).timeout
	queue_free()
func _physics_process(delta: float) -> void:
	global_position+=direction*speed*delta
func _on_body_entered(body:Node)->void:
	if body.is_in_group("player")or body.name.to_lower().contains("player"):
		if body.has_method("take_damage"):
			body.take_damage(damage)
		queue_free()
	elif body is TileMapLayer or body is StaticBody2D or body is TileMap:
		queue_free()
		
