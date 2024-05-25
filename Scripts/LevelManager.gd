extends Node

func _ready():
	GameManager._initialize_game()
	

func _process(delta):
	
	if Input.is_action_just_pressed("Player_Change"):
		GameManager._change_player()
	else :
		pass
