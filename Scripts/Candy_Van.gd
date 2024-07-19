extends Node2D
@onready var door_close = $"Door Close"
@onready var acceleration = $Acceleration

func on_player_enter():
	
	acceleration.playing = true
	$Path2D/PathFollow2D/Area2D/AnimatedSprite2D.play("default")
	await get_tree().create_timer(0.4).timeout
	$Path2D/AnimationPlayer.play("PlayerEnter")
	

func _on_area_2d_body_entered(body):
	if body is Ball:
		door_close.playing = true
		on_player_enter()
		
		body.finish = true
		body._round_end()
		await get_tree().create_timer(0.1).timeout
		body._disable()
		GameManager._lost_player_list.append(body.player)
		$Path2D/PathFollow2D/Area2D/CollisionShape2D.queue_free()

func _disapear():
	queue_free()
