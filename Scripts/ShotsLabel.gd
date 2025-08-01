extends RichTextLabel


@onready var player_1_score = $"../Player 1 Score"
@onready var player_2_score = $"../Player 2 Score"
@onready var player_3_score = $"../Player 3 Score"
@onready var player_4_score = $"../Player 4 Score"

@export var numero_de_jugador : int

var player

func _process(delta):
	match numero_de_jugador:
		1:
			player = player_1_score.PlayerWithScores
		2:
			player = player_2_score.PlayerWithScores
		3:
			player = player_3_score.PlayerWithScores
		4:
			player = player_4_score.PlayerWithScores
	
	if player and player._ball:
		text ="Shots : " + str(player._ball._shoot_number) + " / " + str(GameManager.max_shots)
		
	elif not player:
		text = ""
