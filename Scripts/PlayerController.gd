extends Node2D
class_name Player

enum color {None, Red, Blue, Green, Purple}

@export var _available : bool
@export var _player_color : color

var _ball : RigidBody2D
var _ball_non_instance
var _mouse_position = null
var _is_mouse_down := false
var _mouse_pointer
var _was_available : bool
var _has_ended : bool = false
var _item_selected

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

var _tnt_object = preload("res://Objects/Items/bomb.tscn")
var _kart_object = preload("res://Objects/Items/Path_Cart.tscn")
var _boxing_glove_object = preload("res://Objects/Items/Boxing_Glove.tscn")
var _black_hole_object = preload("res://Objects/Items/Black_Hole.tscn")


func _add_player_to_list():
	GameManager._player_list.append($".")


func _ready():
	GameManager.GameInitialized.connect(_add_player_to_list)
	if not _available:
		pass


func _process(delta):
	if _available and not _was_available:
		Activate()
	if _ball != null and _ball.finish:
		_has_ended = true
func _change_mouse_color():
	match _player_color:
		color.Red:
			Input.set_custom_mouse_cursor(_red_pointer)
		color.Blue:
			Input.set_custom_mouse_cursor(_blue_pointer)
		color.Green:
			Input.set_custom_mouse_cursor(_green_pointer)
		color.Purple:
			Input.set_custom_mouse_cursor(_purple_pointer)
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
	$".".add_child(_ball)


func _input(event):
	if event.is_action_pressed("Black Hole"):
		var BoxInstance
		BoxInstance = _black_hole_object.instantiate()
		BoxInstance.position = get_global_mouse_position()
		get_tree().get_root().add_child(BoxInstance)
	
	if event.is_action_pressed("Boxing"):
		var BoxInstance
		BoxInstance = _boxing_glove_object.instantiate()
		BoxInstance.position = get_global_mouse_position()
		get_tree().get_root().add_child(BoxInstance)
	
	if event.is_action_pressed("kart"):
		var BoxInstance
		BoxInstance = _kart_object.instantiate()
		BoxInstance.position = get_global_mouse_position()
		get_tree().get_root().add_child(BoxInstance)
	
	if event.is_action_pressed("Box"):
		var BoxInstance
		BoxInstance = _tnt_object.instantiate()
		BoxInstance.position = get_global_mouse_position()
		get_tree().get_root().add_child(BoxInstance)
	
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				_is_mouse_down = true;
			else: 
				_is_mouse_down = false;
				_mouse_released()
	if _is_mouse_down:
		_mouse_position = get_local_mouse_position()
	else:
		_mouse_position = null
	queue_redraw()


func _draw():
	if _available:
		if _mouse_position != null and _ball != null:
			var end_point = _mouse_position
			var distance = _ball.position.distance_to(end_point)
			var color
			
			if distance > 100:
				var direction = (end_point - _ball.position).normalized()
				end_point = _ball.position + direction * 100
				
			if distance < 25:
				color = Color.YELLOW
			elif distance < 50:
				color = Color.ORANGE
			elif distance < 75:
				color = Color.ORANGE_RED
			else:
				color = Color.RED
			
			if not _ball.is_moving():
				draw_line(_ball.position, end_point, color, 2)
			end_point = _mouse_position
		if _ball == null:
			print ($".".name + "null Ball")


func _mouse_released():
	if _available and _mouse_position != null:
		if _ball != null and not _ball.is_moving():
			var end_point = _mouse_position
			var distance = _ball.position.distance_to(end_point)
			
			if distance > 50:
				var direction = (end_point - _ball.position).normalized()
				end_point = _ball.position + direction * 100
				
			var forceX = (end_point.x - _ball.position.x) * _ball.movement_factor
			var forceY = (end_point.y - _ball.position.y) * _ball.movement_factor
			
			_ball.apply_impulse(Vector2(-forceX,-forceY)) # - va para el otro lado (probar)
			_ball._shoot_number += 1
			await get_tree().create_timer(1).timeout
			GameManager._change_player()
