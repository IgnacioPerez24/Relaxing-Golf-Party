extends Node2D
@onready var animation = $AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready():
	animation.play("Idle")


func _on_area_2d_body_entered(body):
	if body is Ball:
		body._activate_grenade()
		animation.play("Grabbed")

func destroy():
	queue_free()
