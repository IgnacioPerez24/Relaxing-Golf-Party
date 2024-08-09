extends Area2D

@onready var audio = $AudioStreamPlayer

func _ready():
	$AnimatedSprite2D.play()


func _process(delta):
	pass


func _on_body_entered(body):
	if body.is_in_group("Player_Ball"):
		
		body.linear_velocity = body.linear_velocity / 2
		
		if body.get_linear_velocity().length() < 30:
			
			audio.playing = true
			body._remove_all_pin_joints()
			await get_tree().create_timer(0.1).timeout
			body.trail.visible = true
			body.finish_position = position
			body._round_end()
			await get_tree().create_timer(0.1).timeout
			body._disable()
			var player_entered = body.player
			GameManager._win_player_list.append(player_entered)
			GameManager._calculate_player_score(player_entered)
			await get_tree().create_timer(0.2).timeout
			if GameManager._actual_player in GameManager._win_player_list:
				GameManager._change_player()
