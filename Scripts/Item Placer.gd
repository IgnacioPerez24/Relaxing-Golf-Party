extends RigidBody2D

const MOVEMENT_THRESHOLD = 1.2
const MOVEMENT_FACTOR_GRASS = 2.0
const MOVEMENT_FACTOR_SAND = 1.0

var movement_factor : float
var starting_position : Vector2
var player : Player
var _original_mass = 0.75
var _is_enabled : bool
@onready var collision_shape_2d = $CollisionShape2D

func _ready():
	player = self.get_parent()
	movement_factor = MOVEMENT_FACTOR_GRASS
	starting_position = position
	mass = _original_mass

func is_moving() -> bool:
	return linear_velocity.length() > MOVEMENT_THRESHOLD

func _disable():
	_is_enabled = false
	hide()
	collision_shape_2d.disabled = true
	collision_layer = 8
	global_position = Vector2()

func _enable():
	_is_enabled = true
	show()
	collision_shape_2d.disabled = false
	position = starting_position
	collision_layer = 1
	
