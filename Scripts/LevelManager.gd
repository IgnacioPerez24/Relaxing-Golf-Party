extends Node

var sensitivity = 0.5
var cursor_position = Vector2()

func _ready():
	GameManager._initialize_game()
	cursor_position = get_viewport().get_mouse_position()

func _process(delta):
	
	if Input.is_action_just_pressed("Player_Change"):
		GameManager._change_player()
	else :
		pass
	
	if GameManager.actual_phase == GameManager.GamePhaseEnum.ItemSelectionMenu:
		var joy_x = Input.get_joy_axis(0, JOY_AXIS_LEFT_X)
		var joy_y = Input.get_joy_axis(0, JOY_AXIS_LEFT_Y)
		cursor_position.x += joy_x * sensitivity
		cursor_position.y += joy_y * sensitivity
		cursor_position.x = clamp(cursor_position.x, 0, get_viewport().size.x)
		cursor_position.y = clamp(cursor_position.y, 0, get_viewport().size.y)
		Input.warp_mouse(cursor_position)
