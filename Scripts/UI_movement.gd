extends Sprite2D

var acceleration := 1500
var max_speed := 300
var friction := 0.2
var velocity := Vector2(0 , 0)

func _physics_process(delta):
	var input_vector.x  = Vector2(0, 0)
	
	
