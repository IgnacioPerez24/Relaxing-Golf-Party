extends RigidBody2D

const LAYER_TERRAIN = 0
const LAYER_HOLE = 1
const LAYER_WATER = 2
const LAYER_SAND = 3

const MOVEMENT_THRESHOLD = 1.2
const MOVEMENT_FACTOR_GRASS = 2.0
const MOVEMENT_FACTOR_SAND = 1.0

var movement_factor : float
var _can_particle : bool
var finish_position #posicion del Hoyo para poder realizar la animacion correctamente
var finish : bool = false

func _ready():
	movement_factor = MOVEMENT_THRESHOLD

func _process(delta):
	if !is_moving():
		_can_particle = true
		$"Can Moove Particle".set_emitting(true)
		_can_particle = false
	
	
	if $AnimatedSprite2D.frame == 4:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.play("End")
	

func is_moving():
	return get_linear_velocity().length() > MOVEMENT_THRESHOLD

func _round_end():
	print("Round Ended")
	sleeping = true
	rotation = 0
	lock_rotation = true
	rotation_degrees = 0
	global_position = finish_position
	$AnimatedSprite2D.play("Win",1)

