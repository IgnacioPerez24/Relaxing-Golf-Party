extends Node2D
@onready var audio = $AudioStreamPlayer
@onready var animation = $AnimationPlayer

func _on_area_2d_body_entered(body):
	if body is Ball:
		
		animation.play("Grabbed")
		body.has_sticky_item = true
		

func play_audio():
	audio.playing = true

func destroy():
	queue_free()
