extends Node2D
@export var limit_left:int=-8000
@export var limit_top:int=-3000
@export var limit_right:int=3000
@export var limit_bottom:int=3000
@onready var player:CharacterBody2D=$"Player ( mathew )"
func _ready()->void:
	var layout={
		"player(mathew)":Vector2(0,0),
		"hub arrival":Vector2 (0,150),
		"ELIAS":Vector2(450,-450),
		"MIRA":Vector2(450,450),
		"lore sign":Vector2(-400,-350),
		"hint zone":Vector2(-400,350), 
		"clue status":Vector2(900,-250),
		"cluecheckzone":Vector2(900,250),
		"loop reset":Vector2(1110,750),
		"interactable prop":Vector2(-1800,-900),
		"clue note":Vector2(-1200,-850),
		"hidden clue":Vector2(-1800,950),
		"puzzle switch":Vector2(-2600,-650),
		"reset switches":Vector2(-2600,650),
		"staticharzard":Vector2(-3400,0),
		"hazard zone":Vector2(-3800,500),
		"warden":Vector2(-4500,-400),
		"sequence gate":Vector2(-4500,350),
		"interactable prop2":Vector2(-4500,950),
		"clue pickup":Vector2(-4800,-900),
		"mystery spot":Vector2(-6000,-650),
		"mystery reward":Vector2(-6400,-650),
		"reward gate":Vector2(-6000,700),
		"room wrap":Vector2(1400,250),
		"KeyPickup":Vector2(-6500,0),
		"completion shrine":Vector2(-6400,700),
		"cryptportal":Vector2(1400,-50),
		"exit zone":Vector2(1400,250),
	}
	for node_name in layout:
		var node=get_node_or_null(node_name)
		if node:
			node.position=layout[node_name]
			for child in node.get_children():
				if child is CollisionShape2D:
					child.position=Vector2.ZERO
	if player==null:
		return
	var cam:=player.get_node_or_null("Camera2D")as Camera2D
	if cam==null:
		return
	cam.limit_left=limit_left
	cam.limit_top=limit_top
	cam.limit_right=limit_right
	cam.limit_bottom=limit_bottom
	
