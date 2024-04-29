extends AnimatableBody2D


@export var offset = Vector2(10, -10)
@export var duration = 5.0

func process(delta):
	var i = 0
	i + 1
	move_and_collide(Vector2(0,i))
	
