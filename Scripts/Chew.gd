extends Node2D

func _on_area_2d_body_entered(body):
	if body is Ball:
		body.has_sticky_item = true
		queue_free()
