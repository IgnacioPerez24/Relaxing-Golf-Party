extends TextureButton
func _on_pressed():
	GameManager.clear_scene_items()
	get_tree().change_scene_to_packed(preload("res://Scenes/playerSelector.tscn"))
