extends CanvasLayer

const MAIN_MENU = preload("res://Scenes/playerSelector.tscn")

func _on_pause_manager_toggle(paused):
	$"Pause Menu".visible = paused
	GameManager.Pause = true
	$"Pause Menu/Resume Button".grab_focus()


func _on_pause_button_pressed():
	$PauseManager.call("_toggle_pause")


func _on_resume_button_pressed():
	$PauseManager.call("_toggle_pause")


func _on_main_scene_button_pressed():
	$PauseManager.call("_resume")
	get_tree().quit()


func _on_main_menu_pressed() -> void:
	$PauseManager.call("_resume")
	GameManager.reset_to_default()
	get_tree().change_scene_to_packed(MAIN_MENU)
