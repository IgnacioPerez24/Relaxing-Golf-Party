extends Node2D
# Referencia al TileMap
@onready var tilemap = $World
var autotiler
var can_place

var terrain_tiles =  []

func _ready():
	autotiler = Autotiler.new(tilemap)
	autotiler.maximum_update_size = Autotiler.UPDATE_SIZE_NO_LIMIT

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var mouse_pos : Vector2 = get_global_mouse_position()
			var tile_mouse_pos : Vector2i = tilemap.local_to_map(mouse_pos)
			var atlas_coord : Vector2i = Vector2i(11,1)
			var ground_layer : int = 0
			
			#if retieving_custom_data(tile_mouse_pos, can_place , ground_layer):
			terrain_tiles.append(tile_mouse_pos)
			autotiler.set_cells_terrain_connect(0, terrain_tiles, 0, 3)
			
			#autotiler.set_cells_terrain_connect(0, terrain_tiles, 0, 3)
			#autotiler.update_terrain_tiles(0)

func retieving_custom_data(tile_mouse_pos , custom_data_layer, layer):
	var tile_data : TileData = tilemap.get_cell_tile_data(layer, tile_mouse_pos)
	if tile_data:
		return tile_data.get_custom_data(custom_data_layer)
	else:
		return false

