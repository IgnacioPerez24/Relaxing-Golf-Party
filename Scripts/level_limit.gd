extends Area2D


func _on_body_exited(body: Node2D) -> void:
	if body is Ball:
		body.finish = true
		body._round_end()
		await get_tree().create_timer(0.1).timeout
		body._disable()
		GameManager._lost_player_list.append(body.player)
		print(body.name + " Exited level limit")
