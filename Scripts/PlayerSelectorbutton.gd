extends Button

@export var num : int 

func _on_pressed():
	GameManager.player_amount = num
	get_tree().change_scene_to_packed(GameManager._select_random_level())
