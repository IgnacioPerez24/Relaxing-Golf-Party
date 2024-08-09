extends Control

@onready var fondo= $FondoMenuSeleccion

func _ready():
	GameManager.ObjectSelectionMenu = $"."

func _activate():
	
	GameManager.itemsSelected = 0
	
	$Button._assign()
	$Button2._assign()
	$Button4._assign()
	$Button5._assign()
	$Button3._assign()

func _process(delta):
	match GameManager._actual_player.string_color:
		"Red":
			fondo.modulate = Color(1, 0.216, 0.318)
		"Green":
			fondo.modulate = Color(0.02, 1, 0.277)
		"Blue":
			fondo.modulate = Color(0, 0.259, 0.822)
		"Purple":
			fondo.modulate = Color(0.412, 0.001, 0.616)
	
