extends Node2D
@onready var tilemap = $World
@onready var tilemap_water = $"World Water"
@onready var tilemap_sand = $"World Sand"
@onready var objects = $Objects

	#save_tilemap("res://Maps/"+_actual_map_name+ "_map.golf", tilemap)
	#save_tilemap("res://Maps/"+_actual_map_name+ "_water.golf", tilemap_water)
	#save_tilemap("res://Maps/"+_actual_map_name+ "_sand.golf", tilemap_sand)
	#save_item("res://Maps/"+_actual_map_name+ "_items.golf", objects)
	#save_map_name_to_json("res://Maps/"+_actual_map_name+"_name.json")

func _ready():
	print("Loaded")
	load_tilemap("res://Maps/"+ GameManager.actual_map_name + "_map.golf",tilemap)
	load_tilemap("res://Maps/"+ GameManager.actual_map_name + "_water.golf", tilemap_water)
	load_tilemap("res://Maps/"+ GameManager.actual_map_name + "_sand.golf", tilemap_sand)
	load_objects("res://Maps/"+ GameManager.actual_map_name + "_items.golf")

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
