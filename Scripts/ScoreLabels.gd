extends RichTextLabel

var PlayerWithScores : Player = null
@export var texture_rect : TextureRect

var redPhoto = preload("res://Sprites/Ball Sprites/animated Balls/Red/Red-1.png")
var bluePhoto = preload("res://Sprites/Ball Sprites/animated Balls/Blue/Blue-1.png")
var greenPhoto = preload("res://Sprites/Ball Sprites/animated Balls/Green/Green-1.png")
var purplePhoto = preload("res://Sprites/Ball Sprites/animated Balls/Purple/Purple-1.png")

func _ready():
	GameManager.GameStarted.connect(_initialize_label)
	

func _initialize_label():
	for player in GameManager._player_list:
		if player.player_label == null:
			player.player_label = self
			PlayerWithScores = player
			break
	# Initialize the label text
	text = ""

func _process(delta):
	if PlayerWithScores != null:
		text =str(PlayerWithScores.score)
	else:
		_initialize_label()
	
	if PlayerWithScores != null:
		
		if PlayerWithScores.string_color == "Red":
			texture_rect.texture = redPhoto
		elif PlayerWithScores.string_color == "Blue":
			texture_rect.texture = bluePhoto
		elif PlayerWithScores.string_color == "Green":
			texture_rect.texture = greenPhoto
		elif PlayerWithScores.string_color == "Purple":
			texture_rect.texture = purplePhoto
		
