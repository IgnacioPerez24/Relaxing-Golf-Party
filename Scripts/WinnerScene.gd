extends CanvasLayer
@onready var replay: TextureButton = $VBoxContainer/Replay
@onready var exit: TextureButton = $VBoxContainer/Exit

func _ready():
	GameManager.WinnerScene = self
	replay.grab_focus()


func _on_exit_pressed() -> void:
	get_tree().quit()



func _on_replay_pressed() -> void:
	GameManager.clear_scene_items()
	get_tree().change_scene_to_packed(preload("res://Scenes/playerSelector.tscn"))
