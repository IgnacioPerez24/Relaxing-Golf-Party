extends Area2D

func _ready():
	$AnimatedSprite2D2.modulate.a = 0

func _process(delta):
	if GameManager.actual_phase == GameManager.GamePhaseEnum.GameEditModeOn:
		$AnimatedSprite2D2.modulate.a = 0.5
	else:
		$AnimatedSprite2D2.modulate.a = 0

func _on_body_entered(body):
	if body.is_in_group("Destructible_Object"):
		body.queue_free()


func _on_area_entered(area):
	if area.is_in_group("Destructible_Object"):
		area.queue_free()
