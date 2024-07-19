extends Node2D
@onready var animation = $AnimationPlayer
@onready var audio = $AudioStreamPlayer


func _on_area_2d_body_entered(body):
	if body is Ball:
		animation.play("Grabbed")
		audio.playing = true
		body._apply_bounceless()
		

func destroy():
	queue_free()
