extends Node2D
@onready var animation = $AnimationPlayer
@onready var audio = $AudioStreamPlayer
@onready var area = $Area2D

func _ready():
	animation.play("Idle")

func _on_area_2d_body_entered(body):
	if body is Ball:
		area.set_collision_layer_value(1, false)
		body.ghost_enable()
		animation.play("Grabbed")

func disable():
	queue_free()

