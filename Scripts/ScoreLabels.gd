extends Label

var PlayerWithScores : Player = null

func _ready():
	for player in GameManager._player_list:
		if player.player_label == null:
			player.player_label = self
			PlayerWithScores = player
			break
	# Initialize the label text
	text = ""


func _process(delta):
	if PlayerWithScores != null:
		text = str(PlayerWithScores.name) + " " + str(PlayerWithScores.score)
	else:
		text = ""
