extends Node

enum GamePhaseEnum {StartMenu, Game, GameEditModeOn, ItemSelectionMenu}

var BlackHole = preload("res://Objects/Items/Black_Hole.tscn")
var Bomb = preload("res://Objects/Items/bomb.tscn")
var BoxinGlove = preload("res://Objects/Items/Boxing_Glove.tscn")
var CandyVan = preload("res://Objects/Items/Candy_Van.tscn")
var Cart = preload("res://Objects/Items/Path_Cart.tscn")
var Tnt = preload("res://Objects/Items/TNT.tscn")


var _player_list : Array[Player] = []
var _player_index_current : int = 0
var _actual_player : Player
var ItemsPool = [BlackHole, Bomb, BoxinGlove, CandyVan, Cart, Tnt]
var SceneItems : Array
var current_scene
var actual_phase : GamePhaseEnum 
var ObjectSelectionMenu
var itemsSelected : int = 0 # aca guardo la cantidad de items que se agarraron, si son 4 que cambie la fase de juego
var players_finished : int = 0
var items_placed : int = 0
var players_reposited : int
var editModeHasEnded : bool

signal GameStarted
signal GameInitialized


func _change_player():
	if not _round_ended():
		if _player_index_current < _player_list.size()-1:
			_player_index_current += 1
		else:
			_player_index_current = 0
		_actual_player = _player_list[_player_index_current]
		if _actual_player._has_ended or _actual_player._ball_finish:
			_change_player()
		_activate_actual_player()
	else:
		print("Round Ended")
		pass
	
func _initialize_game():
	_change_phase(GamePhaseEnum.Game)
	_player_list.clear()
	_player_index_current = 0
	GameInitialized.emit()
	_start_game()
	
func _start_game():
	current_scene = get_tree().get_current_scene()
	_change_phase(GamePhaseEnum.Game)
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
	if editModeHasEnded:
		_reposition_player()
	
	await get_tree().create_timer(0.1).timeout
	if !_actual_player._ball_enabled_state and actual_phase == GamePhaseEnum.Game:
		_change_player()
	
	_actual_player._change_mouse_color()
	print(_actual_player.name + " is playing")
	
func _round_ended() -> bool:
	if _player_list[0]._has_ended and _player_list[1]._has_ended and _player_list[2]._has_ended and _player_list[3]._has_ended :
		return true
	else : 
		return false

func Give_Item(Item) : 
	itemsSelected += 1
	_actual_player._item_selected = Item
	print(str(_actual_player._item_selected) + " " + str(itemsSelected) + ": items Selected")
	
	if itemsSelected >= 4:
		ObjectSelectionMenu.hide()
		itemsSelected = 0
		_change_phase(GamePhaseEnum.GameEditModeOn)

func _save_scene_items():
	SceneItems.append(get_tree().get_nodes_in_group("Destructible_Object"))
	for Node in SceneItems:
		print(Node._get_name() + "Saved")
	
func _reposition_scene_items():
	for Object in SceneItems:
		add_child(Object)

func _change_phase(GamePhase):
	actual_phase = GamePhase
	
	await get_tree().create_timer(0.1).timeout
	if actual_phase == GamePhaseEnum.Game:
		ObjectSelectionMenu.hide()
	
	print(str(actual_phase))
	
	for i in _player_list:
		i._game_phase = actual_phase
	
func _player_finished():
	players_finished += 1
	
	if players_finished >= 4:
		_change_phase(GamePhaseEnum.ItemSelectionMenu)
		ObjectSelectionMenu.show()
		ObjectSelectionMenu._activate()
		players_finished = 0

func _item_placed():
	items_placed += 1
	if items_placed >= 4 :
		_change_phase(GamePhaseEnum.Game)
		editModeHasEnded = true
		_reposition_player()

func _reposition_player():
	players_reposited += 1
	_actual_player._ball._enable()
	
	if players_reposited >= 4:
		editModeHasEnded = false
	
