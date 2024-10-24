extends Area2D
@onready var audio = $"../AudioStreamPlayer"

func _ready():
	$"../AnimatedSprite2D".play("default")
	$CollisionShape2D.disabled = true
	get_parent().modulate.a = 0.3

func _process(delta):
	if GameManager._all_players_initialized():
		$CollisionShape2D.disabled = false
		get_parent().modulate.a = 1
	else:
		get_parent().modulate.a = 0.3

func _on_body_entered(body):
	if body is Ball :
		audio.playing = true
		_swap_players_positions()

func _swap_players_positions():
	var ball_positions = []
	var players_to_swap = []

	for player in GameManager._player_list:
		if player._playing:
			ball_positions.append(player._ball.global_position)
			players_to_swap.append(player) 

	ball_positions.shuffle()

	for i in range(players_to_swap.size()):
		players_to_swap[i]._ball.global_position = ball_positions[i]
		
	print("Players positions swapped")
	
	get_parent().queue_free()
	
