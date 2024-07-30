extends RigidBody2D

var velocity: Vector2 = Vector2(200, 200)  # Velocidad inicial
var bounce_factor: float = 1.0  # Factor de rebote

func _ready():
	kinematic


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	position += velocity * delta
	var space_state = get_world_2d().direct_space_state
	var result = space_state.intersect_shape(create_shape(), 1, [], 1)
	if result:
		var normal = result.normal
		velocity = velocity.bounce(normal) * bounce_factor
		position += result.normal * result.depth

func create_shape():
	var shape = RectangleShape2D.new()
	shape.extents = Vector2(20, 20)
	var transform = Transform2D()
	transform.origin = position
	return Physics2DShapeQueryParameters.new().from_shape(shape, transform)
