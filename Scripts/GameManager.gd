extends Node

var _player_list : Array[Player] = []
var _player_index_current : int = 0
var _actual_player : Player

signal GameStarted
signal GameInitialized

func _change_player():
	if _player_index_current < _player_list.size()-1:
		_player_index_current += 1
	else:
		_player_index_current = 0
	_actual_player = _player_list[_player_index_current]
	_activate_actual_player()
	
func _initialize_game():
	_player_list.clear()
	_player_index_current = 0
	GameInitialized.emit()
	_start_game()
	
func _start_game():
	_player_list.shuffle()
	for i in _player_list:
		i._available = false
		_actual_player= _player_list[0]
	GameStarted.emit()
	_activate_actual_player()
	
func _activate_actual_player():
	for i in _player_list:
		i._available = false
	_actual_player._available = true
	

	
