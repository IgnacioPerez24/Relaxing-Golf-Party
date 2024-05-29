extends RigidBody2D
class_name Ball

const MOVEMENT_THRESHOLD = 1.2
const MOVEMENT_FACTOR_GRASS = 2.0
const MOVEMENT_FACTOR_SAND = 1.0

var movement_factor : float
var _can_particle : bool = false
var finish_position : Vector2
var finish : bool = false
var _shoot_number : int = 0
var starting_position : Vector2
var _is_enabled : bool = true
var player : Player

func _ready():
	player = self.get_parent()
	movement_factor = MOVEMENT_FACTOR_GRASS
	starting_position = position

func _process(delta):
	
	if $AnimatedSprite2D.frame == 4 and not $CollisionShape2D.disabled:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.play("End")
		_disable()

func is_moving() -> bool:
	return linear_velocity.length() > MOVEMENT_THRESHOLD

func _round_end():
	print("Round Ended")
	$CollisionShape2D.disabled = true
	finish = true
	sleeping = true
	rotation = 0
	lock_rotation = true
	rotation_degrees = 0
	global_position = finish_position
	$AnimatedSprite2D.play("Win", 1)

func _disable():
	_is_enabled = false
	$CollisionShape2D.disabled = true
	$AnimatedSprite2D.play("End")
	collision_layer = 8
	global_position = Vector2()

func _enable():
	_is_enabled = true
	_shoot_number = 0
	finish = false
	position = starting_position
	$CollisionShape2D.disabled = false
	$AnimatedSprite2D.play("Idle")
	collision_layer = 1
