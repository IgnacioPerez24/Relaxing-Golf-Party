extends Node2D
class_name Player

#region Variables

# Enums
enum color {None, Red, Blue, Green, Purple}
enum ShotType {Normal, Circular, Zigzag}

# Variables Onready y Export 
@export var _available : bool = false
@export var _player_color : color = color.None
@export var _shot_type : ShotType = ShotType.Normal

# Variables de las Pelotas
var _ball : RigidBody2D = null
var _ball_non_instance
var _ball_finish : bool = false
var _ball_enabled_state : bool = false
var _ball_force

# Variables del Mouse y Touch
var _mouse_position 
var _is_mouse_down : bool = false
var _mouse_pointer
var cursor_position : Vector2
var _touch_position : Vector2
var _is_touch_down : bool = false

# Variables de estado
var _was_available : bool = false
var _has_ended : bool = false
var _game_phase
var _item_selected
var _item_icon
var _playing # chequea si el jugador esta jugando 

# Variables de score y estadisticas
var score : float = 0
var shots = 0

# Variables de Jugador
var string_color
var player_label
var player_int 

# Variables de Joystick
var _previous_joy_button_state : bool = false
var _use_joystick : bool = false
var horizontal_Axis
var vertical_Axis
var controller_strings = ["", "", "", "", ""]

# Variables de Suavizado 
var _joy_smoothing_factor : float = 1
var _joy_sensitivity : float = 0.3
var _smoothed_joy_position : Vector2 = Vector2.ZERO

#endregion

#region Precargas de Pelotas y Cursores

var _red_pointer = load("res://Cursors/Pointer_Red.png")
var _blue_pointer = load("res://Cursors/Pointer_Blue.png")
var _green_pointer = load("res://Cursors/Pointer_Green.png")
var _purple_pointer = load("res://Cursors/Pointer_Purple.png")
var _default_pointer = load("res://Cursors/Pointer_Default.png")

var _red_Ball = preload("res://Objects/Balls/Red_Ball.tscn")
var _blue_Ball = preload("res://Objects/Balls/Blue_Ball.tscn")
var _green_Ball = preload("res://Objects/Balls/Green_Ball.tscn")
var _purple_Ball = preload("res://Objects/Balls/Purple_Ball.tscn")
var _default_Ball = preload("res://Objects/Balls/Default_Ball.tscn")

var _item_instancer_animation = preload("res://Scenes/Item instancer.tscn")
#endregion

#region Ready y Process
func _add_player_to_list():
	GameManager._player_list.append(self)

func _ready():
	GameManager.GameInitialized.connect(_add_player_to_list)
	var controller_str_array : Array = []
	cursor_position = get_viewport().get_mouse_position()

	if not _available:
		pass
	

func _process(delta):
	if _ball != null:
		_ball_finish = _ball.finish
		_ball_enabled_state = _ball._is_enabled
		shots = _ball._shoot_number
		if _ball.was_water and _available:
			_ball.was_water = false
			_ball.water_enable()
	
	if _available and not _was_available:
		Activate()
	
	if _ball != null and _ball.finish:
		_has_ended = true
		GameManager._player_finished(self)
		_ball.finish = false
		_has_ended = false
		_playing = false
	
	if self not in GameManager.players_finished:
		_playing = true
	
	# Control joystick movement
	_joystick_movement()
	
	if _item_icon and _available:
		if GameManager.actual_phase == GameManager.GamePhaseEnum.GameEditModeOn:
			Input.set_custom_mouse_cursor(_item_icon)
		elif GameManager.actual_phase == GameManager.GamePhaseEnum.ItemSelectionMenu:
			_change_mouse_color()
	
	if GameManager.actual_phase != GameManager.GamePhaseEnum.Game && GameManager.ObjectSelectionMenuStatus:
		if Input.get_mouse_mode() == Input.MOUSE_MODE_HIDDEN:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.get_mouse_mode() == Input.MOUSE_MODE_HIDDEN
#endregion

#region Input de Mouse, Touch y Joystick
func _input(event):
	horizontal_Axis = Input.get_action_strength(controller_strings[1]) - Input.get_action_strength(controller_strings[0])
	vertical_Axis = Input.get_action_strength(controller_strings[3]) - Input.get_action_strength(controller_strings[2])
	
	_joystick_movement()
	
	if _available: 
		if _game_phase == GameManager.GamePhaseEnum.GameEditModeOn and event.is_action_pressed(controller_strings[4]):
			if _item_icon:
				Input.set_custom_mouse_cursor(_item_icon)
			instantiate_object()
		
		#elif _game_phase == GameManager.GamePhaseEnum.GameEditModeOn and event is InputEventScreenTouch:
			#await get_tree().create_timer(0.1).timeout
			#instantiate_object()
			#await get_tree().create_timer(0.1).timeout
			#GameManager._change_player()
			
		
		if event is InputEventMouseButton and _game_phase == GameManager.GamePhaseEnum.Game:
			if event.button_index == MOUSE_BUTTON_LEFT:
				_is_mouse_down = event.is_pressed()
				if not _is_mouse_down:
					_mouse_released()
		elif event is InputEventScreenTouch and (_game_phase == GameManager.GamePhaseEnum.Game or _game_phase == GameManager.GamePhaseEnum.GameEditModeOn):
			if event.index == 0:
				_is_touch_down = event.is_pressed()
				_touch_position = event.position
				if not _is_touch_down:
					_touch_released()
		
		if _is_mouse_down:
			_mouse_position = get_local_mouse_position()
		elif _is_touch_down:
			_mouse_position = _touch_position
		else:
			_mouse_position = null
		queue_redraw()
#endregion

func instantiate_object():
	if _item_selected:
		var BoxInstance = _item_selected.instantiate()
		var mouse_position = get_global_mouse_position()
		var offset = Vector2(-5, -5)
		BoxInstance.position = mouse_position - offset
		var instanceAnimation = _item_instancer_animation.instantiate()
		instanceAnimation.position = BoxInstance.position
		
		
		get_tree().get_root().add_child(BoxInstance)
		GameManager.try_to_put_object()
		get_tree().get_root().add_child(instanceAnimation)
		GameManager.SceneItems.append(BoxInstance)#
		#_item_selected = null#
		_change_mouse_color()#

#region Funciones de Dibujado
func _draw():
	if _available:
		if _mouse_position != null and _ball != null and _ball._is_enabled:
			var start_point = _ball.position
			var end_point = _mouse_position
			var distance = _ball.position.distance_to(end_point)
			var color : Color
			var max_distance = 30
			var min_distance = 5
			var clamped_distance = clamp(distance, min_distance, max_distance)
			
			if distance > 100:
				var direction = (end_point - _ball.position).normalized()
				end_point = _ball.position + direction * 100
				
			if clamped_distance < 15:
				color = Color.YELLOW
				_ball_force = 60
			elif clamped_distance < 25:
				color = Color.ORANGE
				_ball_force = 80
			else:
				color = Color.RED
				_ball_force = 100
			
			if not _ball.is_moving() and _ball.can_aim:
				var direction = (end_point - start_point).normalized()
				end_point = start_point + direction * clamped_distance
				var line_end_point = end_point - direction * 5
				draw_line(start_point, line_end_point, color, 1.75)
				var perp = Vector2(-direction.y, direction.x) * 3
				var arrow_point_1 = end_point - direction * 5 + perp
				var arrow_point_2 = end_point - direction * 5 - perp
				draw_polygon([end_point, arrow_point_1, arrow_point_2], [color])
				
			elif not _ball.can_aim and not _ball.is_moving():
				var direction = (end_point - start_point).normalized()
				end_point = start_point + direction * 10
				var line_end_point = end_point - direction * 5
				draw_line(start_point, line_end_point, Color.GREEN_YELLOW, 1.75)
				var perp = Vector2(-direction.y, direction.x) * 3
				var arrow_point_1 = end_point - direction * 5 + perp
				var arrow_point_2 = end_point - direction * 5 - perp
				draw_polygon([end_point, arrow_point_1, arrow_point_2], [Color.GREEN_YELLOW])
			
#endregion

#region Funciones de Tiro
func _mouse_released():
	if _available and _mouse_position != null and _ball != null:
		if _ball._is_enabled and not _ball.is_moving():
			
			_ball.ball_shot(_ball_force)
			_apply_shot(_ball)

func _touch_released():
	if _available and _touch_position != null and _ball != null:
		_ball.ball_shot(_ball_force)
		_apply_shot(_ball)
		_touch_position = Vector2()
	

func _apply_shot(_item_to_shot):
	if _available and _mouse_position != null and _item_to_shot != null:
		if _item_to_shot._is_enabled and not _item_to_shot.is_moving():
			var end_point = _mouse_position
			var min_force = 10.0 
			var max_force = 200.0
			var max_distance = 30.0
			var min_distance = 5.0  
			var distance = _item_to_shot.position.distance_to(end_point)
			
			var normalized_distance = clamp((distance - min_distance) / (max_distance - min_distance), 0.0, 1.0)
			var force = lerp(min_force, max_force, normalized_distance)
			var direction = (end_point - _item_to_shot.position).normalized()
			
			
			match _shot_type:
				ShotType.Normal:
					if _ball.mirror_shot:
						var impulse = (direction * force) * _ball.movement_factor
						_item_to_shot.apply_impulse(-impulse)
					else :
						var impulse = (direction * force) * _ball.movement_factor
						_item_to_shot.apply_impulse(impulse)
				ShotType.Circular:
					var initial_impulse = direction * force
					_item_to_shot.apply_impulse(initial_impulse)
					await get_tree().create_timer(0.1).timeout
					_apply_circular_shot(force, end_point, _item_to_shot)
				ShotType.Zigzag:
					_apply_zigzag_shot(force, direction, _item_to_shot)
				
			# Restablecer los valores después de un tiro
			_mouse_position = null
			_touch_position = Vector2()
			_is_mouse_down = false
			_is_touch_down = false
			
			_item_to_shot._shoot_number += 1
			await get_tree().create_timer(1).timeout
			if self == GameManager._actual_player:
				GameManager._change_player()

func _apply_circular_shot(force, target_position, _item_to_shot):
	if _item_to_shot == null:
		return
	var angle_increment = 10 
	var ball_center = _item_to_shot.position
	var target_direction = (target_position - ball_center).normalized()
	var initial_angle = rad_to_deg(atan2(target_direction.y, target_direction.x))
	
	for i in range(36):
		var angle = initial_angle + i * angle_increment
		var radians = deg_to_rad(angle)
		var direction = Vector2(cos(radians), sin(radians))
		var impulse = direction * force * 0.1
		_item_to_shot.apply_impulse(impulse)
		await get_tree().create_timer(0.01).timeout 

func _apply_zigzag_shot(force, initial_direction, _item_to_shot):
	if _item_to_shot == null:
		return
	var zigzag_impulse_strength = force / 4
	var zigzag_angle = 45.0
	var current_direction = initial_direction
	for i in range(6):
		var radians = deg_to_rad(zigzag_angle if i % 2 == 0 else -zigzag_angle)
		var rotated_direction = current_direction.rotated(radians)
		var impulse = rotated_direction * zigzag_impulse_strength
		_item_to_shot.apply_impulse(impulse)
		await get_tree().create_timer(0.2).timeout 
#endregion

#region Activar jugador y asignar pelota
func Activate():
	_was_available = true
	match _player_color:
		color.Red:
			Input.set_custom_mouse_cursor(_red_pointer)
			_ball_non_instance = _red_Ball
		color.Blue:
			Input.set_custom_mouse_cursor(_blue_pointer)
			_ball_non_instance = _blue_Ball
		color.Green:
			Input.set_custom_mouse_cursor(_green_pointer)
			_ball_non_instance = _green_Ball
		color.Purple:
			Input.set_custom_mouse_cursor(_purple_pointer)
			_ball_non_instance = _purple_Ball
		color.None:
			Input.set_custom_mouse_cursor(_default_pointer)
			_ball_non_instance = _default_Ball
		
	_ball = _ball_non_instance.instantiate()
	add_child(_ball)

func Desactivate():
	if _ball != null:
		_ball._disable()

func _change_mouse_color():
	match _player_color:
		color.Red:
			Input.set_custom_mouse_cursor(_red_pointer)
			string_color = "Red"
		color.Blue:
			Input.set_custom_mouse_cursor(_blue_pointer)
			string_color = "Blue"
		color.Green:
			Input.set_custom_mouse_cursor(_green_pointer)
			string_color = "Green"
		color.Purple:
			Input.set_custom_mouse_cursor(_purple_pointer)
			string_color = "Purple"
		color.None:
			Input.set_custom_mouse_cursor(_default_pointer)
#endregion

#region Funciones de Movimiento
func _joystick_movement():
	var joy_button_state = Input.is_action_just_pressed(controller_strings[4])
	if joy_button_state and not _previous_joy_button_state:
		_is_mouse_down = true
		_use_joystick = true
	elif not joy_button_state and _previous_joy_button_state:
		_is_mouse_down = false
		_use_joystick = false
		_mouse_released()
	_previous_joy_button_state = joy_button_state
		
	if horizontal_Axis != null and vertical_Axis !=  null:
		var joy_x = horizontal_Axis  # Eje X del joystick izquierdo
		var joy_y = vertical_Axis  # Eje Y del joystick izquierdo
		
		var raw_joy_position = Vector2(joy_x, joy_y) * _joy_sensitivity
		_smoothed_joy_position = _smoothed_joy_position.lerp(raw_joy_position, _joy_smoothing_factor)
		
		if _smoothed_joy_position.length() > 0:
			if _ball != null:
				_mouse_position = _ball.position + _smoothed_joy_position * 100
		else:
			_mouse_position = null
		queue_redraw()
#endregion

func init_joy_strings():
	controller_strings[0]="Player_" + str(player_int) + "_Left"
	controller_strings[1]="Player_" + str(player_int) + "_Right"
	controller_strings[2]="Player_" + str(player_int) + "_Up"
	controller_strings[3]="Player_" + str(player_int) + "_Down"
	controller_strings[4]="Player_" + str(player_int) + "_Shoot"

func joy_ui_controller(joy):
	if GameManager.actual_phase != GameManager.GamePhaseEnum.Game && GameManager.ObjectSelectionMenuStatus:
		if Input.get_mouse_mode() == Input.MOUSE_MODE_HIDDEN:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		var joy_x = Input.get_joy_axis(joy, JOY_AXIS_LEFT_X)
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

func _player_activated_animation():
	if _ball != null:
		_ball._ball_activated_animation()
		


func set_scaled_mouse_icon(texture: Texture2D, scale: float) -> Texture2D:
	var img = texture.get_image()  # Obtiene la imagen desde la textura
	img.resize(img.get_width() * scale, img.get_height() * scale)  # Redimensiona la imagen
	var new_texture = ImageTexture.new()  # Crea una nueva textura
	new_texture.create_from_image(img)  # Asigna la imagen redimensionada a la nueva textura
	return new_texture  # Devuelve la nueva textura
