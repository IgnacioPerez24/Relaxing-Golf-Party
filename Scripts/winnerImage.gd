extends TextureRect

var red = preload("res://Sprites/Menu/Red.png")
var blue = preload("res://Sprites/Menu/Blue.png")
var purple = preload("res://Sprites/Menu/Purple.png")
var green = preload("res://Sprites/Menu/Green.png")

func _process(delta):
	var player_winner: Player = GameManager.check_winners_and_top_scorers()
	if player_winner != null: 
		match player_winner.string_color:
			"Red": 
				texture = red
			"Blue":
				texture = blue
			"Green":
				texture = green
			"Purple":
				texture = purple
