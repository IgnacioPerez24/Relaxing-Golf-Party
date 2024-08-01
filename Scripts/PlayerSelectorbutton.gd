extends Button

@export var num : int 

func _on_pressed():
	GameManager.player_amount = num
	
