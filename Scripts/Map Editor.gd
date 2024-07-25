extends Node2D
# Referencia al TileMap
@onready var tilemap = $World

enum Mode {tile, packedscene}

var autotiler
var terrain_tiles =  []
var previous_tile_position
var previous_cell
var can_place_item : = true

var _is_mouse_down = false
var _is_right_mouse_down = false
var _is_touch_down = false
var _touch_position = Vector2()

var actual_mode : Mode

var _selected_object

@onready var gui_controller = $"Gui controller"

@onready var audio = $AudioStreamPlayer

func _ready():
	autotiler = Autotiler.new(tilemap)
	autotiler.maximum_update_size = Autotiler.UPDATE_SIZE_NO_LIMIT

func _process(delta):
	if _is_mouse_down and can_place_item:
		#place_other_tiles(_selected_object)
		place_tiles()
	if _is_right_mouse_down and can_place_item:
		remove_tile()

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

func place_tiles():
	var mouse_pos : Vector2 = get_global_mouse_position()
	var tile_mouse_pos : Vector2i = tilemap.local_to_map(mouse_pos)
	var atlas_coord : Vector2i = Vector2i(11,1)
	var ground_layer : int = 0
	
	if previous_tile_position != tile_mouse_pos:
		terrain_tiles.append(tile_mouse_pos)
		autotiler.set_cells_terrain_connect(0, terrain_tiles, 0, 3)
		if !audio.playing:
			audio.playing = true
		autotiler.update_terrains_data()
		
		previous_tile_position = tile_mouse_pos

func place_other_tiles(floorToLoad):
	var mouse_pos = tilemap.get_global_mouse_position()
	var local_pos = tilemap.to_local(mouse_pos)
	var cell = tilemap.local_to_map(local_pos)
	var cell_origin = tilemap.map_to_local(cell)
	if local_pos.x < cell_origin.x:
		cell.x -= 1
	if local_pos.y < cell_origin.y:
			cell.y -= 1
	if previous_cell != cell : 
		
		var floorToInstance = floorToLoad.instantiate()
		var cell_position = tilemap.map_to_local(Vector2(cell))
		floorToInstance.position = cell_position + Vector2(tilemap.tile_set.tile_size.x , tilemap.tile_set.tile_size.y) / 2
		tilemap.add_child(floorToInstance)
		previous_cell = cell

func remove_tile():
	autotiler.update_terrains_data()
	
	var mouse_pos: Vector2 = get_global_mouse_position()
	var tile_mouse_pos: Vector2i = tilemap.local_to_map(mouse_pos)
	var atlas_coord: Vector2i = Vector2i(11, 1)
	var ground_layer: int = 0

	if previous_tile_position != tile_mouse_pos:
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
	
	print("file saved at path " + path)
	file.close()

func save_item(path: String, item):
	pass


func load_tilemap(path:String, tile_map:TileMap) -> void:
	var layer_data = JSON.parse_string(FileAccess.get_file_as_string(path))
	for layer in layer_data.size():
		var tiles = layer_data[layer]
		tile_map.set('layer_%s/tile_data' % layer, tiles)



func _save_button_pressed():
	print("Saved")
	save_tilemap("res://save_game.dat", tilemap)


func _load_button_pressed():
	print("Loaded")
	load_tilemap("res://save_game.dat",tilemap)


func _on_node_is_on_button():
	can_place_item = false


func _on_node_not_on_button():
	can_place_item = true

func _on_gui_controller_packed_scene_changed():
	_selected_object = gui_controller.selected_button_packed_scene
