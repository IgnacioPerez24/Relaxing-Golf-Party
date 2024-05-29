extends Node2D

func on_player_enter():
	$Path2D/PathFollow2D/Area2D/AnimatedSprite2D.play("default")
	await get_tree().create_timer(0.4).timeout
	$Path2D/AnimationPlayer.play("PlayerEnter")

func _on_area_2d_body_entered(body):
	if body is Ball:
		body._disable()
		GameManager._win_player_list.append(body.player)
		on_player_enter()
		$Path2D/PathFollow2D/Area2D/CollisionShape2D.queue_free()

func _disapear():
	queue_free()
