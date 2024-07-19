extends Area2D
@onready var audio = $AudioStreamPlayer

func _process(delta):
	if $"./AnimatedSprite2D".frame == 2:
		$"./AnimatedSprite2D".play("Default")

func _on_body_entered(body):
	pass


func _on_raycast_signals_body_inside(body):
	if(body is Ball):
		$"./AnimatedSprite2D".play("Punch")
		audio.playing = true
		var force = (body.global_position - global_position).normalized()
		force *= 100
		body.apply_central_impulse(force)
