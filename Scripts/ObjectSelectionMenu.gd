extends Control

func _ready():
	GameManager.ObjectSelectionMenu = $"."

func _activate():
	
	GameManager.itemsSelected = 0
	
	$Button._assign()
	$Button2._assign()
	$Button4._assign()
	$Button5._assign()
	$Button3._assign()


