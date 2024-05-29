extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimatedSprite2D.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	if body.is_in_group("Player_Ball"):
		if body.get_linear_velocity().length() < 30:
			body.finish_position = position
			body.finish = true
			body._round_end()
			await get_tree().create_timer(0.1).timeout
			body._disable()
			var player_entered = body.player
			GameManager._win_player_list.append(player_entered)
