extends Node2D

func on_player_enter():
	$Path2D/PathFollow2D/Area2D/AnimatedSprite2D.play("default")
	await get_tree().create_timer(0.4).timeout
	$Path2D/AnimationPlayer.play("PlayerEnter")

func _on_area_2d_body_entered(body):
	if body is Ball:
		
		on_player_enter()
		
		body.finish = true
		body._round_end()
		await get_tree().create_timer(0.1).timeout
		body._disable()
		body._shoot_number = 100
		GameManager._win_player_list.append(body.player)
		$Path2D/PathFollow2D/Area2D/CollisionShape2D.queue_free()

func _disapear():
	queue_free()
