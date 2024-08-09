extends Node

signal is_on_button()

signal not_on_button()

signal packed_scene_changed()

var selected_button_packed_scene

func _on_flag_button_mouse_entered():
	is_on_button.emit()


func _on_flag_button_mouse_exited():
	not_on_button.emit()


func _on_chewing_gum_button_mouse_entered():
	is_on_button.emit()


func _on_chewing_gum_button_mouse_exited():
	not_on_button.emit()


func _on_bush_button_mouse_entered():
	is_on_button.emit()


func _on_bush_button_mouse_exited():
	not_on_button.emit()


func _on_candy_button_mouse_entered():
	is_on_button.emit()


func _on_candy_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_boxing_button_mouse_entered():
	is_on_button.emit()


func _on_boxing_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_bounceless_button_mouse_entered():
	is_on_button.emit()


func _on_bounceless_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_snake_button_mouse_entered():
	is_on_button.emit()


func _on_snake_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_tnt_button_mouse_entered():
	is_on_button.emit()


func _on_tnt_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_incognito_button_mouse_entered():
	is_on_button.emit()


func _on_incognito_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_position_change_button_mouse_entered():
	is_on_button.emit()


func _on_position_change_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_black_hole_button_mouse_entered():
	is_on_button.emit()


func _on_black_hole_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_kart_button_mouse_entered():
	is_on_button.emit()


func _on_kart_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_dumbell_button_mouse_entered():
	is_on_button.emit()


func _on_dumbell_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_zig_zag_button_mouse_entered():
	is_on_button.emit()


func _on_zig_zag_button_mouse_exited():
	not_on_button.emit() # Replace with function body.


func _on_load_button_mouse_entered():
	is_on_button.emit()


func _on_button_2_mouse_exited():
	not_on_button.emit()


func _on_save_button_mouse_entered():
	is_on_button.emit()


func _on_save_button_mouse_exited():
	not_on_button.emit()


func _on_sand_button_mouse_entered():
	is_on_button.emit()


func _on_sand_button_mouse_exited():
	not_on_button.emit()


func _on_land_button_mouse_entered():
	is_on_button.emit()


func _on_land_button_mouse_exited():
	not_on_button.emit()


func _on_water_button_mouse_entered():
	is_on_button.emit()


func _on_water_button_mouse_exited():
	not_on_button.emit()


func _on_text_edit_mouse_entered():
	is_on_button.emit()
	

func _on_text_edit_mouse_exited():
	not_on_button.emit()


func _on_option_button_mouse_entered():
	is_on_button.emit()


func _on_option_button_mouse_exited():
	not_on_button.emit()


func _on_panel_container_5_mouse_entered():
	is_on_button.emit()


func _on_panel_container_5_mouse_exited():
	not_on_button.emit()


func _on_option_button_item_focused(index):
	not_on_button.emit()


func _on_panel_container_6_mouse_entered():
	is_on_button.emit()


func _on_panel_container_6_mouse_exited():
	not_on_button.emit()


func _on_flag_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Flag Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_chewing_gum_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Chewing Gum Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_bush_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Bush Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_candy_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Candy Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_boxing_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Boxing Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_bounceless_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Bounceless Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_snake_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Snake Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_tnt_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Tnt Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_incognito_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Incognito Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_position_change_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Position change Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_black_hole_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Black hole Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_kart_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Kart Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_dumbell_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Dumbell Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()

func _on_zig_zag_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/ZigZag Button"
	if button is AnimatedButton:
		print("zigzag")
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()


func _on_player_button_pressed():
	var button = $"../CanvasLayer/PanelContainer3/GridContainer/Player Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()


func _on_ghost_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Ghost Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()


func _on_grenade_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Grenade Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()


func _on_mirror_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Mirror Button"
	if button is AnimatedButton:
		print("mirror selected")
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()


func _on_no_aim_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/NoAim Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()


func _on_box_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Box Button"
	if button is AnimatedButton:
		selected_button_packed_scene = button.packed_scene
		packed_scene_changed.emit()


func _on_null_button_pressed():
	var button = $"../CanvasLayer/PanelContainer2/GridContainer/Null Button"
	if button is AnimatedButton:
		selected_button_packed_scene = null
		packed_scene_changed.emit()
