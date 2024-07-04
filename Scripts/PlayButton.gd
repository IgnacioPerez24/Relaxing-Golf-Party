extends TextureButton

var scene = preload("res://Scenes/Main Menu.tscn")

func _on_pressed():
	GameManager.clear_scene_items()
	get_tree().change_scene_to_packed(scene)
