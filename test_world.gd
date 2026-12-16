extends Node2D

@export var limit_left: int=0
@export var limits_top:int=0
@export var limit_right:int=640
@export var limit_bottom:int=360

@onready var player:CharacterBody2D=$"Player ( mathew )"
func _ready() -> void:
	if player == null:
		return
		
		var cam:=player.get_node_or_null("Camera2D") as Camera2D
		if cam ==null:
			return
			
			cam.limit_left = limit_left
			cam.limit_top=limit_left
			cam.limit_right=limit_right
			cam.limit_bottom=limit_bottom
			
		
