# Larchrow NPCs & Villagers - simple wandering NPC for Godot 4.
# Attach to an AnimatedSprite2D whose SpriteFrames has idle_<dir> and walk_<dir> (down/left/right/up).
extends AnimatedSprite2D

@export var speed := 18.0
@export var area := Rect2(0, 0, 320, 120)   # where the NPC may walk (parent coordinates)
var facing := "down"
var dir := Vector2.ZERO
var timer := 0.0
var rng := RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize()
	timer = rng.randf_range(0.5, 2.0)
	play("idle_" + facing)

func _process(delta: float) -> void:
	timer -= delta
	if timer <= 0.0:
		timer = rng.randf_range(1.0, 3.0)
		var pick := rng.randi_range(0, 5)
		dir = [Vector2.ZERO, Vector2.ZERO, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT, Vector2.UP][pick]
	if dir != Vector2.ZERO:
		var np := position + dir * speed * delta
		if area.has_point(np):
			position = np
		else:
			dir = -dir
		facing = {Vector2.DOWN: "down", Vector2.LEFT: "left", Vector2.RIGHT: "right", Vector2.UP: "up"}[dir]
		play("walk_" + facing)
	else:
		play("idle_" + facing)
