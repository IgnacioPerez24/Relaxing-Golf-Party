extends Area2D

func _process(delta):
	if $"../AnimatedSprite2D".frame == 2:
		$"../AnimatedSprite2D".play("Default")

func _on_body_entered(body):
	if(body is Ball):
		$"../AnimatedSprite2D".play("Punch")
		var force = (body.global_position - global_position).normalized()
		force *= 100
		body.apply_central_impulse(force)
