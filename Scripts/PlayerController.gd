extends Node2D
class_name Player

enum color {None, Red, Blue, Green, Purple}
enum ShotType {Normal, Circular, Zigzag}

@onready var item_placer = $"Item Placer"

@export var _available : bool = false
@export var _player_color : color = color.None
@export var _shot_type : ShotType = ShotType.Normal

var _ball : RigidBody2D = null
var _ball_non_instance
var _mouse_position 
var _is_mouse_down : bool = false
var _mouse_pointer
var _was_available : bool = false
var _has_ended : bool = false
var _item_selected
var _game_phase
var _ball_finish : bool = false
var _ball_enabled_state : bool = false
var score : float = 0
var shots = 0
var string_color
var test_item_place : bool = false # cambiar esto para la forma de ubicar objetos 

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

var _previous_joy_button_state : bool = false
var _use_joystick : bool = false

func _add_player_to_list():
	GameManager._player_list.append(self)

func _ready():
	GameManager.GameInitialized.connect(_add_player_to_list)

	if not _available:
		pass

func _process(delta):
	if _ball != null:
		item_placer.starting_position = _ball.starting_position
		_ball_finish = _ball.finish
		_ball_enabled_state = _ball._is_enabled
		shots = _ball._shoot_number
	
	if _available and not _was_available:
		Activate()
	
	if _ball != null and _ball.finish:
		_has_ended = true
		GameManager._player_finished()
		_ball.finish = false
		_has_ended = false
	
	if _game_phase == GameManager.GamePhaseEnum.GameEditModeOn and test_item_place:
		item_placer._enable()
	
	elif !_game_phase == GameManager.GamePhaseEnum.GameEditModeOn or !test_item_place:
		item_placer._disable()

	# Control joystick movement
	var joy_button_state = Input.is_joy_button_pressed(0, JOY_BUTTON_A)
	if joy_button_state and not _previous_joy_button_state:
		_is_mouse_down = true
		_use_joystick = true
	elif not joy_button_state and _previous_joy_button_state:
		_is_mouse_down = false
		_use_joystick = false
		_mouse_released()
	_previous_joy_button_state = joy_button_state
		
	var joy_x = Input.get_joy_axis(0, JOY_AXIS_LEFT_X)  # Eje X del joystick izquierdo
	var joy_y = Input.get_joy_axis(0, JOY_AXIS_LEFT_Y)  # Eje Y del joystick izquierdo
	
	if joy_x != 0 or joy_y != 0:
		if _ball != null:
			_mouse_position = _ball.position + Vector2(joy_x, joy_y) * 100
	else:
		_mouse_position = null
	queue_redraw()
	print(_mouse_position)
	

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

func _input(event):
	if event.is_action_pressed("Exit"):
		get_tree().quit()
	if _available and not _use_joystick:  # Solo procesa el input del mouse si no se usa el joystick
		if _game_phase == GameManager.GamePhaseEnum.GameEditModeOn and event.is_action_pressed("place_object"):
			
			if not test_item_place:
				await get_tree().create_timer(0.1).timeout
				GameManager._change_player()
				var BoxInstance = _item_selected.instantiate()
				BoxInstance.position = get_global_mouse_position()
				get_tree().get_root().add_child(BoxInstance)
				GameManager._item_placed()
			
			elif test_item_place: # modo de testeo nuevo
				
				if event.button_index == MOUSE_BUTTON_LEFT:
					if event.is_pressed():
						_is_mouse_down = true
					else: 
						_is_mouse_down = false
						_mouse_released()
				if _is_mouse_down:
					_mouse_position = get_local_mouse_position()
				else:
					_mouse_position = null
				queue_redraw()
		
		if event is InputEventMouseButton and _game_phase == GameManager.GamePhaseEnum.Game:
			if event.button_index == MOUSE_BUTTON_LEFT:
				if event.is_pressed():
					_is_mouse_down = true
				else: 
					_is_mouse_down = false
					_mouse_released()
		if _is_mouse_down:
			_mouse_position = get_local_mouse_position()
		else:
			_mouse_position = null
		queue_redraw()

func _draw():
	if _available or item_placer._is_enabled:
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
			elif clamped_distance < 25:
				color = Color.ORANGE
			else:
				color = Color.RED
			
			if not _ball.is_moving():
				var direction = (end_point - start_point).normalized()
				direction = -direction
				end_point = start_point + direction * clamped_distance
				var line_end_point = end_point - direction * 5
				draw_line(start_point, line_end_point, color, 1.75)
				var perp = Vector2(-direction.y, direction.x) * 3
				var arrow_point_1 = end_point - direction * 5 + perp
				var arrow_point_2 = end_point - direction * 5 - perp
				
				draw_polygon([end_point, arrow_point_1, arrow_point_2], [color])
				#GameManager.camera.shake(0.2, clamped_distance / 300)

func _mouse_released():
	if _available and _mouse_position != null and _ball != null:
		if _ball._is_enabled and not _ball.is_moving():
			_apply_shot()

func _apply_shot():
	if _available and _mouse_position != null and _ball != null:
		if _ball._is_enabled and not _ball.is_moving():
			var end_point = _mouse_position
			var min_force = 10.0 
			var max_force = 200.0
			var max_distance = 30.0
			var min_distance = 5.0  
			var distance = _ball.position.distance_to(end_point)
			
			var normalized_distance = clamp((distance - min_distance) / (max_distance - min_distance), 0.0, 1.0)
			var force = lerp(min_force, max_force, normalized_distance)
			var direction = -(end_point - _ball.position).normalized()
			
			match _shot_type:
				ShotType.Normal:
					var impulse = direction * force
					_ball.apply_impulse(impulse)
				ShotType.Circular:
					var initial_impulse = direction * force
					_ball.apply_impulse(initial_impulse)
					await get_tree().create_timer(0.1).timeout
					_apply_circular_shot(force, end_point)
				ShotType.Zigzag:
					_apply_zigzag_shot(force, direction)
				
			# Restablecer los valores después de un tiro
			_mouse_position = null
			_is_mouse_down = false
			
			_ball._shoot_number += 1
			await get_tree().create_timer(1).timeout
			GameManager._change_player()

func _apply_circular_shot(force, target_position):
	if _ball == null:
		return
	var angle_increment = 10 
	var ball_center = _ball.position
	var target_direction = (target_position - ball_center).normalized()
	var initial_angle = rad_to_deg(atan2(target_direction.y, target_direction.x))
	
	for i in range(36):
		var angle = initial_angle + i * angle_increment
		var radians = deg_to_rad(angle)
		var direction = Vector2(cos(radians), sin(radians))
		var impulse = direction * force * 0.1
		_ball.apply_impulse(impulse)
		await get_tree().create_timer(0.01).timeout 

func _apply_zigzag_shot(force, initial_direction):
	if _ball == null:
		return
	var zigzag_impulse_strength = force / 4
	var zigzag_angle = 45.0
	var current_direction = initial_direction
	for i in range(6):
		var radians = deg_to_rad(zigzag_angle if i % 2 == 0 else -zigzag_angle)
		var rotated_direction = current_direction.rotated(radians)
		var impulse = rotated_direction * zigzag_impulse_strength
		_ball.apply_impulse(impulse)
		await get_tree().create_timer(0.2).timeout 

func _player_activated_animation():
	if _ball != null:
		_ball._ball_activated_animation()
		
# Función adicional para el item_placer
func _apply_test_shot():
	if _available and _mouse_position != null and item_placer != null:
		if item_placer._is_enabled and not item_placer.is_moving():
			var end_point = _mouse_position
			var min_force = 10.0 
			var max_force = 200.0
			var max_distance = 30.0
			var min_distance = 5.0  
			var distance = item_placer.position.distance_to(end_point)
			
			var normalized_distance = clamp((distance - min_distance) / (max_distance - min_distance), 0.0, 1.0)
			var force = lerp(min_force, max_force, normalized_distance)
			var direction = -(end_point - item_placer.position).normalized()
			
			match _shot_type:
				ShotType.Normal:
					var impulse = direction * force
					item_placer.apply_impulse(impulse)
				ShotType.Circular:
					var initial_impulse = direction * force
					item_placer.apply_impulse(initial_impulse)
					await get_tree().create_timer(0.1).timeout
					_apply_circular_shot(force, end_point)
				ShotType.Zigzag:
					_apply_zigzag_shot(force, direction)
				
			# Restablecer los valores después de un tiro
			_mouse_position = null
			_is_mouse_down = false
			
			await get_tree().create_timer(1).timeout
			GameManager._change_player()
