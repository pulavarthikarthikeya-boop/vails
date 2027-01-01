extends Node2D
@export var limit_left:int=-8000
@export var limit_top:int=-3000
@export var limit_right:int=3000
@export var limit_bottom:int=3000
@onready var player:CharacterBody2D=$"Player ( mathew )"
func _ready()->void:
	var layout={
		"Player(mathew)":Vector2(0,0),
		"hub arrival":Vector2 (0,150),
		"ELIAS":Vector2(-40,-100),
		"MIRA":Vector2(-40,40),
		"lore sign":Vector2(-320,-100),
		"hint zone":Vector2(-400,350), 
		"clue status":Vector2(900,-250),
		"cluecheckzone":Vector2(900,250),
		"loop reset":Vector2(1110,750),
		"interactable prop":Vector2(-200,140),
		"clue note":Vector2(-380,0),
		"hidden clue":Vector2(-380,120),
		"puzzle switch":Vector2(-2600,-650),
		"reset switches":Vector2(-2600,650),
		"static harzard":Vector2(-3400,0),
		"hazard zone":Vector2(-3800,500),
		"warden":Vector2(-4500,-400),
		"sequence gate":Vector2(-4620,950),
		"interactable prop2":Vector2(20,140),
		"clue pickup":Vector2(-200,-140),
		"mystery spot":Vector2(-6000,-650),
		"mystery reward":Vector2(-6400,-650),
		"reward gate":Vector2(-6000,700),
		"room wrap": Vector2(1400,550),
		"KeyPickup":Vector2(-100,-40),
		"completion shrine":Vector2(-6400,700),
		"cryptportal":Vector2(60,-60),
		"exit zone":Vector2(60,60),
	}
	var clue_nodes=["lore sign","clue note","interactable prop","hidden clue","interactable prop2","clue pickup"]
	
	for node_name in layout:
		var node=get_node_or_null(node_name)
		if node:
			node.position=layout[node_name]
			if "_start_pos"in node:
				node._start_pos=node.global_position
			for child in node.get_children():
				if child is CollisionShape2D or child is Sprite2D:
					child.position=Vector2.ZERO
				elif child is ColorRect:
					child.position =-child.size/2.0
			if node_name in clue_nodes:
				_spawn_clue_tree(node.position+Vector2(70,-2))
		elif node_name not in ["Player(mathew)","static harzard","room wrap"]:
			print("MISSING NODE: ",node_name)
	if player==null:
		return
	var cam:=player.get_node_or_null("Camera2D")as Camera2D
	if cam==null:
		return
	cam.limit_left=limit_left
	cam.limit_top=limit_top
	cam.limit_right=limit_right
	cam.limit_bottom=limit_bottom
	
func _spawn_clue_tree(pos:Vector2)->void:
	var tree=StaticBody2D.new()
	tree.position=pos
	var trunk=ColorRect.new()
	trunk.size=Vector2(18,34)
	trunk.position=Vector2(-9,-17)
	trunk.color=Color(0.38,0.24,0.12)
	tree.add_child(trunk)
	var leaves=ColorRect.new()
	leaves.size=Vector2(54,44)
	leaves.position=Vector2(-26,-56)
	leaves.color=Color(0.20,0.55,0.24)
	tree.add_child(leaves)
	var col=CollisionShape2D.new()
	var shape=RectangleShape2D.new()
	shape.size=Vector2(18,16)
	col.shape=shape
	col.position=Vector2(0,8)
	tree.add_child(col)
	add_child(tree)
	
	
