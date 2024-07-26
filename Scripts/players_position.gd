extends Sprite2D
class_name PlayerPosition

signal players_position_ready()

func _ready():
	players_position_ready.emit()


