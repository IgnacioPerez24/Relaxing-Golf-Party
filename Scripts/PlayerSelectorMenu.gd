extends MarginContainer

const MAP_EDITOR = preload("res://Scenes/map_editor.tscn")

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
