extends Node2D



func _on_static_body_2d_body_entered(body):
	if body is Ball:
		body.linear_velocity = body.linear_velocity / 3
