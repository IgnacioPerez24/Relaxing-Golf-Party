extends Node

var sensitivity = 0.5
var cursor_position = Vector2()
var deadzone = 0.2 

func _ready():
	GameManager._initialize_game()
	cursor_position = get_viewport().get_mouse_position()

func _process(delta):
	
	if GameManager.actual_phase == GameManager.GamePhaseEnum.ItemSelectionMenu or GameManager.actual_phase == GameManager.GamePhaseEnum.GameEditModeOn:
		if Input.get_mouse_mode() == Input.MOUSE_MODE_HIDDEN:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		var joy_x = Input.get_joy_axis(0, JOY_AXIS_LEFT_X)
		var joy_y = Input.get_joy_axis(0, JOY_AXIS_LEFT_Y)
		if abs(joy_x) > deadzone:
			cursor_position.x += joy_x * sensitivity
		if abs(joy_y) > deadzone:
			cursor_position.y += joy_y * sensitivity
		cursor_position.x = clamp(cursor_position.x, 0, get_viewport().size.x)
		cursor_position.y = clamp(cursor_position.y, 0, get_viewport().size.y)
		Input.warp_mouse(cursor_position)
		if Input.is_joy_button_pressed(0, JOY_BUTTON_A):
			var mouse_click_event = InputEventMouseButton.new()
			mouse_click_event.button_index = MOUSE_BUTTON_LEFT
			mouse_click_event.pressed = true
			mouse_click_event.position = Vector2(cursor_position.x,cursor_position.y)
			Input.parse_input_event(mouse_click_event)
			
			var mouse_release_event = InputEventMouseButton.new()
			mouse_release_event.button_index = MOUSE_BUTTON_LEFT
			mouse_release_event.pressed = false
			mouse_release_event.position = Vector2(cursor_position.x,cursor_position.y)
			Input.parse_input_event(mouse_release_event)
			
			print("mouse click via joystick")
	else :
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
