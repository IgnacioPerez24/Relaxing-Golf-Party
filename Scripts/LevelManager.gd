extends Node

func _ready():
	GameManager._initialize_game()
	

func _process(delta):
	if Input.is_action_pressed("Save_Scene_Items"):
		GameManager._save_scene_items()
		
	if Input.is_action_just_pressed("Player_Change"):
		GameManager._change_player()
	else :
		pass
