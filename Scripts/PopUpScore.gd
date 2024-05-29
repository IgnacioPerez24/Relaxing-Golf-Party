extends Control

@onready var label_1 = $Label
@onready var label_2 = $Label2
@onready var label_3 = $Label3
@onready var label_4 = $Label4

func _process(delta):
	label_1.text = str(GameManager._player_list[0].name)+ ": " + str(GameManager._player_list[0].score)
	label_2.text = str(GameManager._player_list[1].name)+ ": " + str(GameManager._player_list[1].score)
	label_3.text = str(GameManager._player_list[2].name)+ ": " + str(GameManager._player_list[2].score)
	label_4.text = str(GameManager._player_list[3].name)+ ": " + str(GameManager._player_list[3].score)
