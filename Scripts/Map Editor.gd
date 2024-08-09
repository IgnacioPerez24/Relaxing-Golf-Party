extends Node2D
# Referencia al TileMap
enum Mode {tile, packedscene}
enum TileMode {land, sand, water}

var autotiler
var autotiler_water
var autotiler_sand
var terrain_tiles =  []
var terrain_water_tiles = []
var terrain_sand_tiles = []
var previous_tile_position
var previous_cell
var can_place_item : = true

var _actual_map_name

@onready var level_selector = $CanvasLayer/PanelContainer5/OptionButton

var _is_mouse_down = false
var _is_right_mouse_down = false
var _is_touch_down = false
var _touch_position = Vector2()

var actual_mode : Mode
var actual_tile_mode : TileMode

var _selected_object

@onready var gui_controller = $"Gui controller"
@onready var objects = $Objects
@onready var audio = $AudioStreamPlayer


@onready var tilemap : TileMap = $World
@onready var tilemap_water = $"World Water"
@onready var tilemap_sand = $"World Sand"



func _ready():
	autotiler = Autotiler.new(tilemap)
	autotiler_water = Autotiler.new(tilemap_water)
	autotiler_sand = Autotiler.new(tilemap_sand)
	autotiler.maximum_update_size = Autotiler.UPDATE_SIZE_NO_LIMIT
	autotiler_water.maximum_update_size = Autotiler.UPDATE_SIZE_NO_LIMIT
	autotiler_sand.maximum_update_size= Autotiler.UPDATE_SIZE_NO_LIMIT
	
	load_map_selector()


func load_map_selector():
	var maps_path = "user://"
	var map_names = get_map_names_from_golf_files(maps_path)
	populate_level_selector(map_names)


func _process(delta):
	if _is_mouse_down and can_place_item:
		if actual_mode == Mode.tile:
			match actual_tile_mode:
				TileMode.land:
					place_tiles(3)
				TileMode.water:
					place_tiles(4)
				TileMode.sand:
					place_tiles(5)
		elif actual_mode == Mode.packedscene:
			place_other_tiles(_selected_object)
		
	if _is_right_mouse_down and can_place_item:
		match actual_tile_mode:
				TileMode.land:
					remove_tile(3)
				TileMode.water:
					remove_tile(4)
				TileMode.sand:
					remove_tile(5)
	
	if $CanvasLayer/PanelContainer4/TextEdit.text == "":
		pass

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			_is_mouse_down = event.is_pressed()
			if not _is_mouse_down:
				_mouse_released()
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			_is_right_mouse_down = event.is_pressed()
	elif event is InputEventScreenTouch:
		_is_touch_down = event.is_pressed()
		_touch_position = event.position
		if not _is_touch_down:
			_touch_released()

func place_tiles(numero_de_terreno : int): # 3 es Land 4 es Water 5 es Sand
	
	var mouse_pos : Vector2 = get_global_mouse_position()
	var tile_mouse_pos : Vector2i = tilemap.local_to_map(mouse_pos)
	var atlas_coord : Vector2i = Vector2i(11,1)
	var ground_layer : int = 0
	
	if numero_de_terreno == 4:
		if previous_tile_position != tile_mouse_pos:
			terrain_water_tiles.append(tile_mouse_pos)
			autotiler_water.set_cells_terrain_connect(2, terrain_water_tiles, 0, numero_de_terreno)
			if !audio.playing:
				audio.playing = true
			autotiler_water.update_terrains_data()
			
			previous_tile_position = tile_mouse_pos
	
	elif numero_de_terreno == 3:
		if previous_tile_position != tile_mouse_pos:
			terrain_tiles.append(tile_mouse_pos)
			autotiler.set_cells_terrain_connect(0, terrain_tiles, 0, numero_de_terreno)
			if !audio.playing:
				audio.playing = true
			autotiler.update_terrains_data()
			
			previous_tile_position = tile_mouse_pos
	
	elif numero_de_terreno == 5:
		if previous_tile_position != tile_mouse_pos:
			terrain_sand_tiles.append(tile_mouse_pos)
			autotiler_sand.set_cells_terrain_connect(3, terrain_sand_tiles, 0, numero_de_terreno)
			if !audio.playing:
				audio.playing = true
			autotiler_sand.update_terrains_data()
			
			previous_tile_position = tile_mouse_pos

func place_other_tiles(floorToLoad):
	if floorToLoad:
		var mouse_pos = tilemap.get_global_mouse_position()
		var local_pos = tilemap.to_local(mouse_pos)
		var cell = tilemap.local_to_map(local_pos)
		var cell_origin = tilemap.map_to_local(cell)
		if local_pos.x < cell_origin.x:
			cell.x -= 1
		if local_pos.y < cell_origin.y:
			cell.y -= 1
		
		cell.x += 1
		cell.y += 1
		
		if previous_cell != cell:
			var tile_id = tilemap.get_cell_source_id(0, cell)
			if tile_id != -1:
				var floorToInstance = floorToLoad.instantiate()
				
				var cell_position = tilemap.map_to_local(cell)
				var grid_size = tilemap.tile_set.tile_size
				var snapped_position = Vector2(
					floor(cell_position.x / grid_size.x) * grid_size.x,
					floor(cell_position.y / grid_size.y) * grid_size.y
					)
				floorToInstance.position = tilemap.to_global(snapped_position)
				
				objects.add_child(floorToInstance)
				previous_cell = cell

				
func remove_tile(numero_de_terreno):
	autotiler.update_terrains_data()
	
	var mouse_pos: Vector2 = get_global_mouse_position()
	var tile_mouse_pos: Vector2i = tilemap.local_to_map(mouse_pos)
	var atlas_coord: Vector2i = Vector2i(11, 1)
	var ground_layer: int = 0
	
	
	if previous_tile_position != tile_mouse_pos:
		if numero_de_terreno == 4:
			if previous_tile_position != tile_mouse_pos:
				terrain_water_tiles.erase(tile_mouse_pos)
				tilemap_water.set_cell(ground_layer, tile_mouse_pos, -1)
				autotiler_water.set_cells_terrain_connect(0, terrain_water_tiles, 0, numero_de_terreno)
				if !audio.playing:
					audio.playing = true
				autotiler_water.update_terrains_data()
			
			previous_tile_position = tile_mouse_pos
		
		elif numero_de_terreno == 3:
			if tile_mouse_pos in terrain_tiles:
				terrain_tiles.erase(tile_mouse_pos)
				tilemap.set_cell(ground_layer, tile_mouse_pos, -1)  # Remove the tile from the tilemap
				autotiler.set_cells_terrain_connect(0, terrain_tiles, 0, 3)
				if not audio.playing:
					audio.playing = true
				autotiler.update_terrains_data()
			previous_tile_position = tile_mouse_pos
	

func _mouse_released():
	pass

func _touch_released():
	pass
	
	
func save_tilemap(path: String, tile_map: TileMap) -> void:
	var layers = tile_map.get_layers_count()
	var tile_map_layers = []
	tile_map_layers.resize(layers)

	for layer in range(layers):
		tile_map_layers[layer] = tile_map.get("layer_%s/tile_data" % layer)

	var file = FileAccess.open(path, FileAccess.WRITE)
	
	file.store_string(JSON.stringify(tile_map_layers))
	
	print("tilemap saved at path " + path)
	file.close()

func save_item(path: String, objects_node) -> void:
	var scene_objects = []
	for object in objects_node.get_children():
		scene_objects.append({
			"scene": object.scene_file_path,
			"position": object.position
		})
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(JSON.stringify(scene_objects))
	print("objects saved at path " + path)
	file.close()



func load_tilemap(path:String, tile_map:TileMap) -> void:
	var layer_data = JSON.parse_string(FileAccess.get_file_as_string(path))
	for layer in layer_data.size():
		var tiles = layer_data[layer]
		tile_map.set('layer_%s/tile_data' % layer, tiles)


func load_objects(path: String) -> void:
	var file = FileAccess.open(path, FileAccess.READ)
	var scene_objects = JSON.parse_string(file.get_as_text())
	for obj_data in scene_objects:
		var scene_path = obj_data["scene"]
		var item_position = obj_data["position"]
		var packed_scene = load(scene_path)
		if packed_scene:
			var instance = packed_scene.instantiate()
			#var position_vector = Vector2(item_position.split(",")[0].strip_edges().to_float(), item_position.split(",")[1].strip_edges().to_float())
			instance.position = string_to_vector2(item_position)
			objects.add_child(instance)
	file.close()


static func string_to_vector2(string := "") -> Vector2:
	if string:
		var new_string: String = string
		new_string = new_string.erase(0, 1)
		new_string = new_string.erase(new_string.length() - 1, 1)
		var array: Array = new_string.split(", ")

		return Vector2(int(array[0]), int(array[1]))

	return Vector2.ZERO


func save_map_name_to_json(path: String) -> void:
	var file = FileAccess.open(path, FileAccess.WRITE)
	var data = {"actual_map_name": _actual_map_name}
	file.store_string(JSON.stringify(data))
	file.close()
	print("Map name saved as JSON at path " + path)


func get_map_names_from_golf_files(path: String) -> Array:
	var map_names = []
	var dir = DirAccess.open(path)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if file_name.ends_with("_map.golf"):
				var map_name = file_name.substr(0, file_name.find("_map.golf"))
				if not map_name in map_names:
					map_names.append(map_name)
			file_name = dir.get_next()
		dir.list_dir_end()
	return map_names


func populate_level_selector(map_names: Array) -> void:
	level_selector.clear()
	for name in map_names:
		level_selector.add_item(name)


func _save_button_pressed():
	print("Saved")
	_actual_map_name = $CanvasLayer/PanelContainer4/TextEdit.text
	GameManager.actual_map_name = _actual_map_name
	print(_actual_map_name)
	save_tilemap("user://"+_actual_map_name+ "_map.golf", tilemap)
	save_tilemap("user://"+_actual_map_name+ "_water.golf", tilemap_water)
	save_tilemap("user://"+_actual_map_name+ "_sand.golf", tilemap_sand)
	save_item("user://"+_actual_map_name+ "_items.golf", objects)
	save_map_name_to_json("user://"+_actual_map_name+"_name.golf")
	load_map_selector()


func _load_button_pressed():
	print("Loaded")
	_clear_all()
	GameManager.actual_map_name = _actual_map_name
	load_tilemap("user://"+_actual_map_name+ "_map.golf",tilemap)
	load_tilemap("user://"+_actual_map_name+ "_water.golf", tilemap_water)
	load_tilemap("user://"+_actual_map_name+ "_sand.golf", tilemap_sand)
	load_objects("user://"+_actual_map_name+ "_items.golf")


func _on_node_is_on_button():
	can_place_item = false


func _on_node_not_on_button():
	can_place_item = true

func _on_gui_controller_packed_scene_changed():
	_selected_object = gui_controller.selected_button_packed_scene
	actual_mode = Mode.packedscene


func _on_sand_button_pressed():
	actual_mode = Mode.tile
	actual_tile_mode = TileMode.sand


func _on_land_button_pressed():
	actual_mode = Mode.tile
	actual_tile_mode = TileMode.land


func _on_water_button_pressed():
	actual_mode = Mode.tile
	actual_tile_mode = TileMode.water


func _on_clear_button_pressed():
	_clear_all()

func _clear_all():
	for x in range(tilemap.get_used_rect().position.x, tilemap.get_used_rect().size.x):
		for y in range(tilemap.get_used_rect().position.y, tilemap.get_used_rect().size.y):
			tilemap.set_cell(0, Vector2i(x, y), -1)
	
	for x in range(tilemap_water.get_used_rect().position.x, tilemap_water.get_used_rect().size.x):
		for y in range(tilemap_water.get_used_rect().position.y, tilemap_water.get_used_rect().size.y):
			tilemap_water.set_cell(0, Vector2i(x, y), -1)
	
	for x in range(tilemap_sand.get_used_rect().position.x, tilemap_sand.get_used_rect().size.x):
		for y in range(tilemap_sand.get_used_rect().position.y, tilemap_sand.get_used_rect().size.y):
			tilemap_sand.set_cell(0, Vector2i(x, y), -1)
	
	for obj in objects.get_children():
		obj.queue_free()
	
	terrain_tiles.clear()
	terrain_water_tiles.clear()
	terrain_sand_tiles.clear()
	print("All tiles and objects have been cleared.")

func _on_play_map_button_pressed():
	save_tilemap("user://"+_actual_map_name+ "_map.golf", tilemap)
	save_tilemap("user://"+_actual_map_name+ "_water.golf", tilemap_water)
	save_tilemap("user://"+_actual_map_name+ "_sand.golf", tilemap_sand)
	save_item("user://"+_actual_map_name+ "_items.golf", objects)
	GameManager.actual_map_name = _actual_map_name
	get_tree().change_scene_to_file("res://Scenes/map_loader.tscn")


func _on_option_button_item_selected(index):
	_actual_map_name = level_selector.get_item_text(index)
	GameManager.actual_map_name = _actual_map_name
	print(_actual_map_name)


func _on_option_button_item_focused(index):
	_actual_map_name = level_selector.get_item_text(index)
	GameManager.actual_map_name = _actual_map_name
