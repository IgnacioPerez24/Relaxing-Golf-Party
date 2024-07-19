extends Node2D

@onready var audio = $AudioStreamPlayer
@onready var animation = $AnimationPlayer


func _on_area_2d_body_entered(body):
	if body is Ball:
		animation.play("Grabbed")
		audio.playing = true
		body._activate_incognito()

func destroy():
	queue_free()
