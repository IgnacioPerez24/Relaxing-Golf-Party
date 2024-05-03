extends Area2D

func _process(delta):
	if $"../AnimatedSprite2D".frame == 2:
		$"../AnimatedSprite2D".play("Default")

func _on_body_entered(body):
	if(body is Ball):
		$"../AnimatedSprite2D".play("Punch")
