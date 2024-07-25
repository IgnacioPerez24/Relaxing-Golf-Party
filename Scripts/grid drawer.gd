extends Node2D

@export var grid_color: Color = Color(1, 1, 1, 0.5)
@onready var tilemap_level: TileMap = $"../World"
var cell_size: Vector2
@onready var camera: Camera2D = $"../Camera2D"

func _ready():
	cell_size = tilemap_level.tile_set.tile_size

func _draw():
	var viewport = get_viewport()
	var viewport_rect = viewport.get_visible_rect()
	var width = viewport_rect.size.x
	var height = viewport_rect.size.y
	var camera_pos 
	if camera:
		camera_pos = camera.get_position()
	else:
		camera_pos = Vector2.ZERO
	var offset_x = int(camera_pos.x) % int(cell_size.x)
	var offset_y = int(camera_pos.y) % int(cell_size.y)
	print(offset_x)
	print(offset_y)
	for x in range(cell_size.x/2, width + cell_size.x, cell_size.x):
		draw_line(Vector2(x , 0), Vector2(x - offset_x, height), grid_color)
	for y in range(cell_size.y/2, height + cell_size.y, cell_size.y):
		draw_line(Vector2(0, y - offset_y), Vector2(width, y - offset_y), grid_color)

func save(path:String, tile_map:TileMap) -> void:
	# Get the number of layers
	var layers = tile_map.get_layers_count()
	var tile_map_layers = []
	# Resize the array to the number of layers
	tile_map_layers.resize(layers)

	# Get the tile_data from each layer
	for layer in layers:
		tile_map_layers[layer] = tile_map.get("layer_%s/tile_data" % layer)

	# Save the array to a file as a JSON
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(JSON.stringify(tile_map_layers))
	file.close()
	

func load(path:String, tile_map:TileMap) -> void:
	# Read the file as a String and parse the JSON
	var layer_data = JSON.parse_string(FileAccess.get_file_as_string(path))
	# For each entry in the array, set the tilemap layer tile_data
	for layer in layer_data.size():
		var tiles = layer_data[layer]
		tile_map.set('layer_%s/tile_data' % layer, tiles)
