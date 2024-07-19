extends Node2D

@onready var animation = $AnimationPlayer
@onready var audio = $AudioStreamPlayer

func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_area_2d_body_entered(body):
	if body is Ball:
		audio.playing = true
		animation.play("Grabbed")
		body._apply_dumbbell()
		

func destroy():
	queue_free()
