extends Control

@onready var label_1 = $Label
@onready var label_2 = $Label2
@onready var label_3 = $Label3
@onready var label_4 = $Label4

var labels = []

func _ready():
	labels.append(label_1) 
	labels.append(label_2)
	labels.append(label_3)
	labels.append(label_4)

func _process(delta): #hay muchas chances de que el _player_list aca no funcione correctamente
	for i in range(len(GameManager._player_list)):
		labels[i].text = str(GameManager._player_list[i].name) + ": " + str(GameManager._player_list[i].score)
