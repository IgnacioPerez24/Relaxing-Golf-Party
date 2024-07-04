extends Button

@export var num : int 

func _on_pressed():
	GameManager.max_score = num

