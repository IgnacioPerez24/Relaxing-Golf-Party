extends Node2D

@onready var animation = $AnimationPlayer


func _ready():
	animation.play("Idle")




func _on_area_2d_body_entered(body):
	if body is Ball:
		body.mirrorshot_enable()
		animation.play("grabbed")


func destroy():
	queue_free()
