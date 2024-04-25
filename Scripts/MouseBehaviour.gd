extends Node2D

var _mouse_position = null
var _is_mouse_down := false
@onready var _ball = $Ball
var _mouse_down_position = null

func _ready():
	pass

func _process(delta):
	pass 
	
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				_is_mouse_down = true;
				_mouse_down_position = get_local_mouse_position()
			else: 
				_is_mouse_down = false;
				_mouse_released()
	if event is InputEventMouseMotion and _is_mouse_down:
		_mouse_position = get_local_mouse_position()
	else:
		_mouse_position = null
	queue_redraw()
	
func _draw():
	if _mouse_position != null and _mouse_position != _mouse_down_position:
		var end_point = _mouse_position
		var distance = _mouse_down_position.distance_to(end_point)
		var color
		
		if distance > 100:
			var direction = (end_point - _ball.position).normalized()
			end_point = _mouse_down_position + direction * 100
			
		if distance < 25:
			color = Color.YELLOW
		elif distance < 50:
			color = Color.ORANGE
		elif distance < 75:
			color = Color.ORANGE_RED
		else:
			color = Color.RED
		
		if !_ball.is_moving():
			draw_line(_mouse_down_position, end_point, color, 2)
		end_point = _mouse_position

func _mouse_released():
	if _mouse_position != null and !_ball.is_moving():
		var end_point = _mouse_position
		var distance = _ball.position.distance_to(end_point)
		
		if distance > 50:
			var direction = (end_point - _mouse_down_position).normalized()
			end_point = _mouse_down_position + direction * 100
			
		var forceX = (end_point.x - _mouse_down_position.x) * 2
		var forceY = (end_point.y - _mouse_down_position.y) * 2
		
		_ball.apply_impulse(Vector2(forceX,forceY))
