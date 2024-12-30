extends Node

enum GamePhaseEnum {StartMenu, Game, GameEditModeOn, ItemSelectionMenu}

#region Preloads de Items y Niveles
var BlackHole = preload("res://Objects/Items/Black_Hole.tscn")
var Bomb = preload("res://Objects/Items/bomb.tscn")
var BoxinGlove = preload("res://Objects/Items/RigidBoingGlove.tscn")
var CandyVan = preload("res://Objects/Items/Candy_Van.tscn")
var Cart = preload("res://Objects/Items/Path_Cart.tscn")
var Tnt = preload("res://Objects/Items/TNT.tscn")
var PositionChange = preload("res://Objects/Items/Change_Position.tscn")
var Chew = preload("res://Objects/Items/Chew.tscn")
var Dumbbell = preload("res://Objects/Items/dumbbell.tscn")
var Bounceless = preload("res://Objects/Items/Bounceless.tscn")
var Snake = preload("res://Objects/Items/Snake.tscn")
var Zigzag = preload("res://Objects/Items/ZigZag.tscn")
var Bush = preload("res://Objects/Items/Bush.tscn")
var Incognito = preload("res://Objects/Items/Incognito.tscn")
var Grenade = preload("res://Objects/Items/grenade.tscn")
var Ghost = preload("res://Objects/Items/ghost.tscn")
var Mirror = preload("res://Objects/Items/mirror_shot.tscn")
var NoAim = preload("res://Objects/Items/no_aim.tscn")
var Box = preload("res://Objects/Items/Box.tscn")


var LEVEL_0 = preload("res://Scenes/Mapas/level_0.tscn")
var LEVEL_2 = preload("res://Scenes/Mapas/level_2.tscn")
var LEVEL_3 = preload("res://Scenes/Mapas/level_3.tscn")
var LEVEL_4 = preload("res://Scenes/Mapas/level_4.tscn")
var LEVEL_5 = preload("res://Scenes/Mapas/level_5.tscn")
#endregion

#region Variables del Juego
var _player_list : Array[Player] = []
var _player_index_current : int = 0
var _actual_player : Player
var ItemsPool = [BlackHole, Bomb, BoxinGlove, CandyVan, Cart, Tnt,
 PositionChange, Chew, Dumbbell, Bounceless, Snake, Zigzag, Bush, Incognito, Grenade, Ghost, Mirror, NoAim, Box]
var SceneItems : Array = []
var current_scene
var actual_phase : GamePhaseEnum
var ObjectSelectionMenu
var ObjectSelectionMenuStatus : bool = false
var itemsSelected : int = 0 # cantidad de items seleccionados
var players_finished : Array = []
var items_placed : int = 0
var players_reposited : int = 0
var editModeHasEnded : bool = false
var rng = RandomNumberGenerator.new()
var WinnerScene
var camera
var player_amount : int = 4
var Pause : bool
var max_score : int = 500
var max_shots = 10
var actual_map_name  = "a"
var one_controller = true
var protected_areas = []
#endregion

#region Variables de Estado de Jugadores
var _finished_player_list : Array[Player] = []
var _lost_player_list : Array[Player] = []
var _win_player_list : Array[Player] = []
var _levels : Array[PackedScene] = [LEVEL_0,LEVEL_2,LEVEL_3,LEVEL_4,LEVEL_5]
#endregion

#region Señales
signal GameStarted
signal GameInitialized
signal ObjectPlaced
#endregion

#region Funciones del Ciclo de Juego
func _process(_delta):
	
	if _finished_player_list.size() + _win_player_list.size() + _lost_player_list.size() >= _player_list.size():
		_finished_player_list.clear()
		_win_player_list.clear()
		_lost_player_list.clear()
		_change_phase(GamePhaseEnum.ItemSelectionMenu)
	
	if check_winners_and_top_scorers() != null and WinnerScene != null and ObjectSelectionMenu != null:
		WinnerScene.show()
		ObjectSelectionMenu.hide()
		ObjectSelectionMenuStatus = false
	
	if not _round_ended() and _actual_player in players_finished:
		_change_player()

func _change_player():
	if not _round_ended():
		_player_index_current = (_player_index_current + 1) % _player_list.size()
		_actual_player = _player_list[_player_index_current]
		var attempts = 0
		while _actual_player in _finished_player_list and attempts < _player_list.size():
			_player_index_current = (_player_index_current + 1) % _player_list.size()
			_actual_player = _player_list[_player_index_current]
			attempts += 1
		
		if attempts >= _player_list.size():
			print("Todos los jugadores han terminado, terminando la ronda")
			_round_end()
			return

		_actual_player._player_activated_animation()
		_activate_actual_player()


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
	for player in _player_list:
		player._available = false
	_actual_player = _player_list[0]
	
	if one_controller : 
		var _cont: int = 0
		for i in _player_list.size():
			_cont += 1
			_player_list[i].player_int = 1
			_player_list[i].init_joy_strings()
		GameStarted.emit()
		_activate_actual_player()
	else :
		var _cont: int = 0
		for i in _player_list.size():
			_cont += 1
			_player_list[i].player_int = _cont
			_player_list[i].init_joy_strings()
		GameStarted.emit()
		_activate_actual_player()
	

func _activate_actual_player():
	for player in _player_list:
		player._available = false
	_actual_player._available = true
	
	if editModeHasEnded:
		_reposition_player()

	await get_tree().create_timer(0.1).timeout
	#if not _actual_player._ball_enabled_state and actual_phase == GamePhaseEnum.Game:
		#_change_player()

	_actual_player._change_mouse_color()
	
#endregion

#region Funciones de Rondas
func _round_ended() -> bool:
	for player in _player_list:
		if player != null:
			if not player._has_ended:
				return false
	return true

func _round_end():
	print("Round Ended")
#endregion

#region Funciones de Items y Escenas
func Give_Item(item):
	itemsSelected += 1
	_actual_player._item_selected = item
	print(str(_actual_player._item_selected) + " " + str(itemsSelected) + ": items Selected")

	if itemsSelected >= _player_list.size():
		ObjectSelectionMenu.hide()
		ObjectSelectionMenuStatus = false
		itemsSelected = 0
		_change_phase(GamePhaseEnum.GameEditModeOn)

func _save_scene_items():
	SceneItems = get_tree().get_nodes_in_group("Destructible_Object")
	for node in SceneItems:
		print(node.name + " Saved")

func _reposition_scene_items():
	for obj in SceneItems:
		add_child(obj)

func _change_phase(new_phase):
	actual_phase = new_phase

	await get_tree().create_timer(0.1).timeout
	if actual_phase == GamePhaseEnum.Game and ObjectSelectionMenu != null:
		ObjectSelectionMenu.hide()
		ObjectSelectionMenuStatus = false

	#print(str(actual_phase))

	for player in _player_list:
		player._game_phase = actual_phase

func _player_finished(player_finished):
	if player_finished not in players_finished:
		players_finished.append(player_finished) 
	
	for player in players_finished:
		print("player has finished")
	
	if players_finished.size() == _player_list.size():
		_change_phase(GamePhaseEnum.ItemSelectionMenu)
		await get_tree().create_timer(1).timeout
		ObjectSelectionMenu.show()
		ObjectSelectionMenu._activate()
		ObjectSelectionMenuStatus = true
		players_finished.clear()

func _calculate_player_score(player):
	var puntos_base = 100
	var factor_de_penalizacion = 10.0
	
	var tiros = player.shots
	var puntos = max(0, puntos_base - (tiros * factor_de_penalizacion))
	if puntos < 0:
		puntos = 0
	player.score += puntos
	print(str(player.get_name()) + " has " + str(player.score) + " points")
		
func _item_placed():
	items_placed += 1
	if items_placed >= _player_list.size():
		await get_tree().create_timer(0.2).timeout
		_change_phase(GamePhaseEnum.Game)
		editModeHasEnded = true
		_reposition_player()
		items_placed = 0

func _reposition_player():
	players_reposited += 1
	_actual_player._ball._enable()

	if players_reposited >= _player_list.size():
		editModeHasEnded = false
		players_reposited = 0

func _select_random_level() -> PackedScene:
	var i = 0
	i = rng.randf_range(0,_levels.size())
	
	return _levels[i]
#endregion

#region Funciones Utilitarias
func _all_players_initialized() -> bool:
	_await(0.1)
	for player in _player_list:
		if player._ball == null or player._ball.global_position == Vector2():
			return false
	return true

func _await(seconds):
	await get_tree().create_timer(seconds).timeout

func check_winners_and_top_scorers() -> Player:
	var winners = []
	
	var max_score_player 

	for player in _player_list:
		if player != null and player.score >= max_score:
			winners.append(player)
			if max_score_player == null:
				max_score_player = player
			elif max_score_player.score < player.score:
				max_score_player = player
	
	return max_score_player

func clear_scene_items():
	for item in SceneItems:
		item.queue_free()
#endregion

func get_actual_player_int() -> int:
	return _actual_player.player_int 

func reset_to_default():
	_player_list.clear()
	_finished_player_list.clear()
	_lost_player_list.clear()
	_win_player_list.clear()
	players_finished.clear()
	_player_index_current = 0
	_actual_player = null
	itemsSelected = 0
	items_placed = 0
	players_reposited = 0
	actual_phase = GamePhaseEnum.StartMenu
	editModeHasEnded = false
	Pause = false
	player_amount = 4
	max_score = 500
	max_shots = 10
	actual_map_name = "a"
	one_controller = true
	SceneItems.clear()
	clear_scene_items()
	current_scene = null
	camera = null
	rng = RandomNumberGenerator.new()
	protected_areas = []
	print("GameManager ha sido restablecido a los valores predeterminados.")


func Give_Icon(item_image):
	_actual_player._item_icon = item_image

func try_to_put_object():
	var was_an_object 
	await get_tree().create_timer(0.2).timeout
	for prot_area in protected_areas:
		if prot_area.has_objects_inside():
			was_an_object = true
	if !was_an_object:
		_actual_player._item_selected = null
		_change_player()
		_item_placed()
	
