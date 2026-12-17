class_name RoomWrap
extends Node2D

signal loop_wrapped

@export var target:Node2D
@export var room_size:Vector2=Vector2(640,360)
@export var margin:float=0.0

func _ready()->void:
		if target ==null:
			target=get_node_or_null("../player")as Node2D
			
func _physics_process(_delta:float)->void:
	if target ==null:
		return
		
	var pos:=target.global_position
	var wrapped:=false

	if pos.x>room_size.x+margin:
		pos.x=-margin
		wrapped=true
	elif pos.x<-margin:
		pos.x=room_size.x+margin
		wrapped=true
		
	if pos.y>room_size.y+margin:
		pos.y=-margin
		wrapped=true
	elif pos.y <-margin:
		pos.y=room_size.y+margin
		wrapped=true
				
	if wrapped:
		target.global_position=pos
		loop_wrapped.emit()
