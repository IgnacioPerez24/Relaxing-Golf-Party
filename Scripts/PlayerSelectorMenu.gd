extends MarginContainer

const MAP_EDITOR = preload("res://Scenes/map_editor.tscn")

var _selected_map

@onready var play: PanelContainer = $"../Play container"
@onready var map_editor: PanelContainer = $"../Map Editor container"
@onready var controller: PanelContainer = $"../Controller Amount container"
@onready var player_amount: PanelContainer = $"../Player Amount container"
@onready var golf: PanelContainer = $"../Golf Button container"
@onready var exit: PanelContainer = $"../Exit container"



func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		play.show()
		#map_editor.show()  // habilitar esto para cuando el level editor este listo
		exit.show()
		player_amount.hide()
		controller.hide()
		golf.hide()
		$"../Golf Button container/Play Button".grab_focus()

func _ready() -> void:
	$"../Play container/Play Button".grab_focus()
	
	

func _on_new_map_pressed():
	get_tree().change_scene_to_packed(MAP_EDITOR)

func _on_random_map_button_down():
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_packed(GameManager._select_random_level())

func _on_training_mode_pressed():
	GameManager.player_amount = 1
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_packed(GameManager._select_random_level())

func _on_one_controller_pressed():
	GameManager.one_controller = true

func _on_more_than_one_pressed():
	GameManager.one_controller = false

func _on_play_button_pressed() -> void:
	_selected_map = GameManager._select_random_level()
	play.hide()
	map_editor.hide()
	exit.hide()
	player_amount.show()
	$"../Player Amount container/VBoxContainer2/HBoxContainer/1 Player button".grab_focus()

func _on_map_editor_pressed() -> void:
	_selected_map = MAP_EDITOR
	play.hide()
	map_editor.hide()
	exit.hide()
	player_amount.show()
	$"../Player Amount container/VBoxContainer2/HBoxContainer/1 Player button".grab_focus()

func _on_1_player_button_pressed() -> void:
	GameManager.player_amount = 1
	player_amount.hide()
	controller.show()
	$"../Controller Amount container/HBoxContainer/1 controller".grab_focus()

func _on_2_player_button_pressed() -> void:
	GameManager.player_amount = 2
	player_amount.hide()
	controller.show()
	$"../Controller Amount container/HBoxContainer/1 controller".grab_focus()

func _on_3_player_button_pressed() -> void:
	GameManager.player_amount = 3
	player_amount.hide()
	controller.show()
	$"../Controller Amount container/HBoxContainer/1 controller".grab_focus()

func _on_4_player_button_pressed() -> void:
	GameManager.player_amount = 4
	player_amount.hide()
	controller.show()
	$"../Controller Amount container/HBoxContainer/1 controller".grab_focus()

func _on_1_controller_pressed() -> void:
	GameManager.one_controller = true
	controller.hide()
	golf.show()
	$"../Golf Button container/Play Button".grab_focus()

func _on_morethan1_controller_pressed() -> void:
	GameManager.one_controller = false
	controller.hide()
	golf.show()
	$"../Golf Button container/Play Button".grab_focus()

func _on_golf_button_pressed() -> void:
	await get_tree().create_timer(0.2).timeout
	get_tree().change_scene_to_packed(_selected_map)

func _on_exit_pressed() -> void:
	get_tree().quit()
