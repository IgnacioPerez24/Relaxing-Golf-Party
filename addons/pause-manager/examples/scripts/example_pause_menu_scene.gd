extends CanvasLayer


func _on_pause_manager_toggle(paused):
	$"Pause Menu".visible = paused
	GameManager.Pause = true

func _on_pause_button_pressed():
	$PauseManager.call("_toggle_pause")


func _on_resume_button_pressed():
	$PauseManager.call("_toggle_pause")


func _on_main_scene_button_pressed():
	$PauseManager.call("_resume")
	get_tree().quit()
