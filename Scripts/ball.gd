extends RigidBody2D
class_name Ball

const MOVEMENT_THRESHOLD = 1.2
var MOVEMENT_FACTOR_GRASS = 0.7
var MOVEMENT_FACTOR_SAND = 0.4

var movement_factor : float = 1
var _can_particle : bool = false
var finish_position : Vector2
var finish : bool = false
var _shoot_number : int = 0
var starting_position : Vector2
var _is_enabled : bool = true
var player : Player
var has_sticky_item = false
var pin_joints = []
var _is_dumbbell = false
var _original_mass = 0.4
var _is_bounceless= false
@onready var trail = $Trail
var pin_joined_body
var incognito_mode : bool = false
var was_water : bool = false
var can_aim = true
var mirror_shot = false
var grenade_mode: bool = false

const GOLF_KICK = preload("res://Sounds/Golf kick 2.mp3")
const GOLF_STRETCH = preload("res://Sounds/409851__pipe98x__estiron.mp3")
const GOLF_SHOT = preload("res://Sounds/Golf-shot-1.mp3")
const SPAWN = preload("res://Sounds/Spawn.mp3")
const ACTIVATE = preload("res://Sounds/Activate.mp3")

@onready var particle: CPUParticles2D = $Particles
@onready var ball_sounds = $"Ball Sounds"

var BALL_EXPLOSION = preload("res://Scenes/BallExplosion.tscn")

var default_physics_material = preload("res://Physics Materials/Ball.tres")
var bounceless_physics_material = preload("res://Physics Materials/Ball2.tres")

func _ready():
	play_sound(SPAWN, 1.2, -10)
	player = self.get_parent()
	movement_factor = MOVEMENT_FACTOR_GRASS
	starting_position = position
	mass = _original_mass
	

func _process(delta):
	
	if $AnimatedSprite2D.frame == 4 and not $CollisionShape2D.disabled:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.play("End")
		_disable()
	
	if not is_moving():
		check_shots_amount()
	
		
	if has_sticky_item:
		$AnimatedSprite2D.play("Chew")
	
	if incognito_mode:
		$AnimatedSprite2D.play("Incognito")
		if not player._available:
			get_parent().modulate.a = 0
			trail.visible = false
		else:
			get_parent().modulate.a = 1
	elif get_parent().modulate.a == 0:
		get_parent().modulate.a = 1
	
	if grenade_mode:
		$AnimatedSprite2D.play("Grenade")

func check_shots_amount():
	if _shoot_number >= GameManager.max_shots:
		_disable()
		_shoot_number = 0
		finish = true
		await get_tree().create_timer(1).timeout
		_disable()
		GameManager._lost_player_list.append(self)


func is_moving() -> bool:
	return linear_velocity.length() > MOVEMENT_THRESHOLD

func _round_end():
	print("Round Ended")
	disable_modes()
	$CollisionShape2D.disabled = true
	finish = true
	sleeping = true
	rotation = 0
	lock_rotation = true
	rotation_degrees = 0
	global_position = finish_position
	$AnimatedSprite2D.play("Win", 1)
	trail.visible = false
	await get_tree().create_timer(0.2).timeout

func _disable():
	_remove_all_pin_joints()
	_is_enabled = false
	$CollisionShape2D.disabled = true
	$AnimatedSprite2D.play("End")
	collision_layer = 8
	global_position = Vector2()
	_is_dumbbell = false
	trail.visible = false
	pin_joined_body = null

func _enable():
	play_sound(SPAWN, 1.2)
	Input.start_joy_vibration(player.player_int-1,0.5,0.5,0.2)
	movement_factor = MOVEMENT_FACTOR_GRASS
	_is_enabled = true
	_shoot_number = 0
	finish = false
	mirror_shot = false
	grenade_mode = false
	can_aim = true
	position = starting_position
	$CollisionShape2D.disabled = false
	$AnimatedSprite2D.play("Idle")
	collision_layer = 1
	lock_rotation = false
	mass = _original_mass
	physics_material_override = default_physics_material
	player._shot_type = Player.ShotType.Normal
	pin_joined_body = null
	ghost_disable()
	await get_tree().create_timer(2).timeout
	trail.visible = true

func ball_shot(shoot_force):
	var volume
	if shoot_force > 80:
		volume = 0
	elif shoot_force > 60:
		volume = -5
	elif shoot_force > 40:
		volume = -10
	elif shoot_force > 20:
		volume = -15
	else:
		volume = -20
	
	play_sound(GOLF_SHOT , 1 , volume)

func ball_aiming():
	play_sound(GOLF_STRETCH)
	

func _on_body_entered(body):
	
	print(name + " collided with " + body.name)
	if body is Ball and has_sticky_item:
		
		_create_pin_joint(body)
		pin_joined_body = body
		print(str(self.name) + " sticked to " + str(body.name))
	
	if grenade_mode and body is Ball:
		var explosion = BALL_EXPLOSION.instantiate()
		explosion.global_position = global_position
		get_tree().get_root().add_child(explosion)
		grenade_mode = false
		$AnimatedSprite2D.play("Idle")
	
	if body != pin_joined_body:
		GameManager.camera.shake(0.25, linear_velocity.length() / 200)
		var vel = linear_velocity.length()
		var pitch
		
		if vel > 100:
			pitch = 0.30
		elif vel > 80:
			pitch = 0.50
		elif vel > 60:
			pitch = 0.80
		elif vel > 40:
			pitch = 1.20
		elif vel > 20:
			pitch = 1.60
		else:
			pitch = 2.0
		
		if vel > 50:
			particle.emitting = true;
		play_sound(GOLF_KICK , pitch)
		joy_vibration()
	
	if body.has_method("get_collision_layer"):
		var collision_layer = body.collision_layer
		print("Cuerpo colisionado en capa: ", collision_layer)


func _create_pin_joint(other_ball):
	var pin_joint = PinJoint2D.new()
	pin_joint.position = global_position
	pin_joint.node_a = get_path()
	pin_joint.node_b = other_ball.get_path()
	get_tree().current_scene.add_child(pin_joint)
	pin_joints.append(pin_joint)

func _remove_all_pin_joints():
	for pin_joint in pin_joints:
		if pin_joint:
			pin_joint.queue_free()
	pin_joints.clear()

func _apply_dumbbell():
	mass = 1

func _apply_bounceless():
	physics_material_override = bounceless_physics_material

func _activate_snake_shot():
	player._shot_type = Player.ShotType.Circular

func _activate_zigzag_shot():
	player._shot_type = Player.ShotType.Zigzag

func _activate_incognito():
	incognito_mode = true

func _ball_activated_animation():
	if _is_enabled:
		Input.start_joy_vibration(player.player_int-1,0.5,0.5,0.2)
		$AnimationPlayer.play("player_activated")
		play_sound(ACTIVATE)

func disable_modes():
	player._shot_type = Player.ShotType.Normal
	_is_dumbbell = false
	pin_joined_body = null
	physics_material_override = default_physics_material
	has_sticky_item = false
	incognito_mode = false

func set_sound( ball_sound ):
	ball_sounds.stream = ball_sound

func stop_sound():
	ball_sounds.stream = null

func get_pitch() -> float:
	return ball_sounds.pitch_scale

func set_pitch( pitch ):
	ball_sounds.pitch_scale = pitch

func play_sound( ball_sound , pitch : float = 1 , volume : float = 0):
	stop_sound()
	ball_sounds.volume_db = volume
	ball_sounds.stream = ball_sound
	set_pitch(pitch)
	ball_sounds.playing = true

func _on_area_2d_body_shape_entered(body_rid, body, body_shape_index, local_shape_index):
	if body is TileMap:
		var tile_coordinates = body.get_coords_for_body_rid(body_rid)
		
		for layer_index in body.get_layers_count():
			var tile_data = body.get_cell_tile_data(layer_index, tile_coordinates)
			
			if not (tile_data is TileData):
				continue
			else:
				if layer_index != 3 and layer_index != 2:
					movement_factor = MOVEMENT_FACTOR_GRASS
				
				elif layer_index == 3:
					_is_on_sand()
				
				elif layer_index == 2:
					_is_on_water()
				
	
	

func _is_on_sand():
	print(str(name) + " is on sand" )
	linear_velocity = linear_velocity/ 4
	movement_factor = MOVEMENT_FACTOR_SAND

func _is_on_water():
	if linear_velocity.length() >= 200:
		return
	print(linear_velocity.length())
	print(str(name) + " is on water" )
	linear_velocity = linear_velocity/ 2
	await get_tree().create_timer(0.5).timeout
	$CollisionShape2D.disabled = true
	sleeping = true
	rotation = 0
	lock_rotation = true
	rotation_degrees = 0
	_remove_all_pin_joints()
	$AnimatedSprite2D.play("Win", 1)
	trail.visible = false
	await get_tree().create_timer(0.5).timeout
	$AnimatedSprite2D.play("End")
	was_water = true

func water_enable():
	play_sound(SPAWN, 1.2)
	movement_factor = MOVEMENT_FACTOR_GRASS
	_is_enabled = true
	position = starting_position
	$CollisionShape2D.disabled = false
	$AnimatedSprite2D.play("Idle")
	collision_layer = 1
	lock_rotation = false
	await get_tree().create_timer(2).timeout
	trail.visible = true


func ghost_enable():
	set_collision_layer_value(1,false)
	set_collision_layer_value(6,true)
	set_collision_mask_value(1,false)
	set_collision_mask_value(6,true)
	$AnimatedSprite2D.modulate.a = 0.5


func ghost_disable():
	set_collision_layer_value(1,true)
	set_collision_layer_value(6,false)
	set_collision_mask_value(1,true)
	set_collision_mask_value(6,false)
	$AnimatedSprite2D.modulate.a = 1


func disable_aiming():
	can_aim = false

func mirrorshot_enable():
	mirror_shot = true

func _activate_grenade():
	grenade_mode = true
	

func joy_vibration():
	Input.start_joy_vibration(player.player_int-1,0.5,0.5,0.2)
	await get_tree().create_timer(0.2).timeout
	Input.stop_joy_vibration(player.player_int-1)
