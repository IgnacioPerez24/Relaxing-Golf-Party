extends Node2D
# Referencia al TileMap
@onready var tilemap = $World
var autotiler

func _ready():
	autotiler = Autotiler.new(tilemap)
	autotiler.maximum_update_size = Autotiler.UPDATE_SIZE_NO_LIMIT

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var tile_position = tilemap.local_to_map(get_local_mouse_position())
			#tilemap.set_cell(0,tile_position,0,Vector2i(1,1))
			var cells = [tile_position]
			var terrain_set_id = 3  
			var terrain_id = 1 
			autotiler.set_cells_terrain_connect(0, cells, terrain_set_id, terrain_id)
			autotiler.update_terrain_tiles(0)

