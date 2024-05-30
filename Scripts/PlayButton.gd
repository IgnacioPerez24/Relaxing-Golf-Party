extends TextureButton

func _on_pressed():
	get_tree().change_scene_to_packed(GameManager._select_random_level())
