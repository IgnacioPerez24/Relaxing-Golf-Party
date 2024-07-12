extends Node

var sensitivity = 0.5
var cursor_position = Vector2()
var deadzone = 0.2 
var _blue_player = preload("res://Players/Blue_Player.tscn")
var _green_player = preload("res://Players/Green_Player.tscn")
var _purple_player = preload("res://Players/Purple_Player.tscn")
var _red_player = preload("res://Players/Red_Player.tscn")


func _ready():
	
	match GameManager.player_amount:
		1:
			instance_player(_red_player, "red")
		2:
			instance_player(_red_player, "red")
			instance_player(_blue_player, "blue")
		3:
			instance_player(_red_player, "red")
			instance_player(_blue_player, "blue")
			instance_player(_green_player, "green")
		4:
			instance_player(_red_player, "red")
			instance_player(_blue_player, "blue")
			instance_player(_green_player, "green")
			instance_player(_purple_player, "purple")
	
	GameManager._initialize_game()
	cursor_position = get_viewport().get_mouse_position()

func _process(delta):
	
	joy_ui_controller(0)
	joy_ui_controller(1)
	joy_ui_controller(2)
	joy_ui_controller(3)

func instance_player (player, player_name):
	var players_position_node = $"../playersPosition"
	var player_instance = player.instantiate()
	player_instance.position = players_position_node.position
	player_instance.name = player_name
	add_child(player_instance)

func joy_ui_controller(joy):
	if GameManager.actual_phase != GameManager.GamePhaseEnum.Game:
		if Input.get_mouse_mode() == Input.MOUSE_MODE_HIDDEN:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		var joy_x = Input.get_joy_axis(joy, JOY_AXIS_LEFT_X)
		var joy_y = Input.get_joy_axis(joy, JOY_AXIS_LEFT_Y)
		if abs(joy_x) > deadzone:
			cursor_position.x += joy_x * sensitivity
		if abs(joy_y) > deadzone:
			cursor_position.y += joy_y * sensitivity
		cursor_position.x = clamp(cursor_position.x, 0, get_viewport().size.x)
		cursor_position.y = clamp(cursor_position.y, 0, get_viewport().size.y)
		Input.warp_mouse(cursor_position)
		if Input.is_joy_button_pressed(joy, JOY_BUTTON_A):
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
			
	else :
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
