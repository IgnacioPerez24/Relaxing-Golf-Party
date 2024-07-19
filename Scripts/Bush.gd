extends Node2D
@onready var audio = $AudioStreamPlayer
@onready var animation = $AnimationPlayer

func _on_static_body_2d_body_entered(body):
	if body is Ball:
		audio.playing = true
		animation.play("Entered")
		body.linear_velocity = body.linear_velocity / 3
