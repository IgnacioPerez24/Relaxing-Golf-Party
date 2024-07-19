extends Node2D

@onready var audio = $AudioStreamPlayer

func _on_area_2d_body_entered(body):
	if body is Ball:
		audio.playing = true
		body._activate_snake_shot()
		self.hide()
		await get_tree().create_timer(1).timeout 
		queue_free()
