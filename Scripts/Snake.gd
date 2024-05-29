extends Node2D


func _on_area_2d_body_entered(body):
	if body is Ball:
		body._activate_snake_shot()
		queue_free()
