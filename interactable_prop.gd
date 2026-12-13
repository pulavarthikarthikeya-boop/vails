extends StaticBody2D

@onready var interact_range:Area2D =$"interact range"
@onready var prompt_label: Label = $"prompt lable"

var _player_in_range:bool=false


func _ready() -> void:
	prompt_label.visible=false
	interact_range.body_entered.connect(_on_interact_range_body_entered)
	interact_range.body_exited.connect(_on_interact_range_body_exited)
	
func _unhandled_input(event: InputEvent) -> void:
		if _player_in_range and event.is_action_pressed("ui_accept"):
			print("mathew interacted with:",name)
			prompt_label.text="[interacted!]"

				
			
			
			
func _on_interact_range_body_entered(body:Node2D)-> void:
				if body is CharacterBody2D:
					_player_in_range=true
					prompt_label.visible=true
					
func _on_interact_range_body_exited(body: Node2D) ->void:
						if body is CharacterBody2D:
							_player_in_range=false
							prompt_label.visible=false
							
							
			
			
			
			
	
	

	
	
	
