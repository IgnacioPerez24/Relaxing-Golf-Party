extends RigidBody2D

const MOVEMENT_THRESHOLD = 1.2
var _can_particle : bool = false

func _ready():
	pass 


func _process(delta):
	if !is_moving():
		_can_particle = true
		$"Can Moove Particle".set_emitting(true)
		_can_particle = false

func is_moving():
	return get_linear_velocity().length() > MOVEMENT_THRESHOLD


func _on_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	pass # Replace with function body.
