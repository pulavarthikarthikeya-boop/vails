extends Area2D

@export var sign_label="east wing"
@export var sign_line="the air smeels like cold iron and old chalk"

func _ready():
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body.name.contains("mathew"):
		print("["+ sign_label+" ]"+ sign_label)
		
