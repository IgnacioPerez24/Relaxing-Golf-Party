extends TextureButton

var items = {
	"Cart": {"image": preload("res://Sprites/Items Image/Kart.png"), "type": GameManager.Cart},
	"CandyVan": {"image": preload("res://Sprites/Items Image/CandyGolf.png"), "type": GameManager.CandyVan},
	"Tnt": {"image": preload("res://Sprites/Items Image/Tnt.png"), "type": GameManager.Tnt},
	"BoxingGlove": {"image": preload("res://Sprites/Items Image/BoxingGlove.png"), "type": GameManager.BoxinGlove},
	"BlackHole": {"image": preload("res://Sprites/Items Image/BlackHole.png"), "type": GameManager.BlackHole},
	"Bomb": {"image": preload("res://Sprites/Items Image/Bomb.png"), "type": GameManager.Bomb},
	"PositionChange": {"image": preload("res://Sprites/Items Image/Change_position1.png"), "type": GameManager.PositionChange},
	"Chew": {"image": preload("res://Sprites/Items Image/Chew.png"), "type": GameManager.Chew},
	"Dumbbell": {"image": preload("res://Sprites/Items Image/dumbbell.png"), "type": GameManager.Dumbbell},
	"Bounceless": {"image": preload("res://Sprites/Items Image/Bounceless.png"), "type": GameManager.Bounceless},
	"Snake": {"image": preload("res://Sprites/Items Image/snake.png"), "type": GameManager.Snake},
	"Zigzag": {"image": preload("res://Sprites/Items Image/ZigZag.png"), "type": GameManager.Zigzag},
	"Bush": {"image": preload("res://Sprites/Items Image/bush.png"), "type": GameManager.Bush},
	"Incognito": {"image": preload("res://Sprites/Items Image/Incognito.png"), "type": GameManager.Incognito},
	"Grenade": {"image": preload("res://Sprites/Items/Grenade/Grenade.png"), "type": GameManager.Grenade},
	"Ghost": {"image": preload("res://Sprites/Items/Ghost/Ghost1.png"), "type": GameManager.Ghost},
	"Mirror": {"image": preload("res://Sprites/Items/MirrorShot/mirrorShot.png"), "type": GameManager.Mirror},
	"NoAim": {"image": preload("res://Sprites/Items/No Aim/no aim.png"), "type": GameManager.NoAim},
	"Box": {"image": preload("res://Sprites/Items/Box/Box.png"), "type": GameManager.Box}
}

var rng = RandomNumberGenerator.new()
var itemType
var itemImage

func _assign():
	show()
	var n = rng.randi_range(0, 1000) % items.size()
	var item_key = items.keys()[n]
	itemType = items[item_key]["type"]
	itemImage = items[item_key]["image"]
	$".".texture_normal = itemImage

func _disable():
	hide()

func _on_pressed():
	print(get_name() + " pressed")
	GameManager.Give_Item(itemType)
	GameManager.Give_Icon(itemImage)
	GameManager._change_player()
	_disable()
