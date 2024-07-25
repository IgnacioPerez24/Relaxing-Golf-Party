extends Node2D
# Referencia al TileMap
@onready var tilemap = $World
var autotiler
var terrain_tiles =  []
var previous_tile_position

var _is_mouse_down = false
var _is_touch_down = false
var _touch_position = Vector2()


@onready var audio = $AudioStreamPlayer

func _ready():
	autotiler = Autotiler.new(tilemap)
	autotiler.maximum_update_size = Autotiler.UPDATE_SIZE_NO_LIMIT

func _process(delta):
	if _is_mouse_down:
		place_tiles()

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			_is_mouse_down = event.is_pressed()
			if not _is_mouse_down:
				_mouse_released()
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			place_other_tiles()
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

func place_other_tiles():
	var mouse_pos : Vector2 = get_global_mouse_position()
	var cell : Vector2i = tilemap.local_to_map(mouse_pos)
	var floorToLoad = load("res://Objects/Hole.tscn")
	var floorToInstance = floorToLoad.instantiate()
	var cell_position = tilemap.map_to_local(Vector2(cell))
	floorToInstance.position = cell_position + Vector2(tilemap.tile_set.tile_size.x , tilemap.tile_set.tile_size.y) / 2
	tilemap.add_child(floorToInstance)

func _mouse_released():
	pass

func _touch_released():
	pass
