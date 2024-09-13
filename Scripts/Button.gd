extends TextureButton

var items = {
	"Cart": {"image": preload("res://Sprites/Items Image/Kart.png"), "type": GameManager.Cart, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/kartMouse.png")},
	"CandyVan": {"image": preload("res://Sprites/Items Image/CandyGolf.png"), "type": GameManager.CandyVan, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/CandyGolfMouse.png")},
	"Tnt": {"image": preload("res://Sprites/Items Image/Tnt.png"), "type": GameManager.Tnt, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/TntMouse.png")},
	"BoxingGlove": {"image": preload("res://Sprites/Items Image/BoxingGlove.png"), "type": GameManager.BoxinGlove, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/BoxingGloveMouse.png")},
	"BlackHole": {"image": preload("res://Sprites/Items Image/BlackHole.png"), "type": GameManager.BlackHole, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/BlackHoleMouse.png")},
	"Bomb": {"image": preload("res://Sprites/Items Image/Bomb.png"), "type": GameManager.Bomb, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/BombMouse.png")},
	"PositionChange": {"image": preload("res://Sprites/Items Image/Change_position1.png"), "type": GameManager.PositionChange, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/changePosMouse.png")},
	"Chew": {"image": preload("res://Sprites/Items Image/Chew.png"), "type": GameManager.Chew, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/ChewMouse.png")},
	"Dumbbell": {"image": preload("res://Sprites/Items Image/dumbbell.png"), "type": GameManager.Dumbbell, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/DumbellMouse.png")},
	"Bounceless": {"image": preload("res://Sprites/Items Image/Bounceless.png"), "type": GameManager.Bounceless, "mouseIcon":preload("res://Sprites/Mouse Items Sprites/BouncelessMouse.png") },
	"Snake": {"image": preload("res://Sprites/Items Image/snake.png"), "type": GameManager.Snake, "mouseIcon":preload("res://Sprites/Mouse Items Sprites/SnakeMouse.png") },
	"Zigzag": {"image": preload("res://Sprites/Items Image/ZigZag.png"), "type": GameManager.Zigzag, "mouseIcon":preload("res://Sprites/Mouse Items Sprites/ZigZagMouse.png") },
	"Bush": {"image": preload("res://Sprites/Items Image/bush.png"), "type": GameManager.Bush, "mouseIcon":preload("res://Sprites/Mouse Items Sprites/BushMouse.png") },
	"Incognito": {"image": preload("res://Sprites/Items Image/Incognito.png"), "type": GameManager.Incognito, "mouseIcon":preload("res://Sprites/Mouse Items Sprites/IncognitoMouse.png") },
	"Grenade": {"image": preload("res://Sprites/Items/Grenade/Grenade.png"), "type": GameManager.Grenade, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/GrenadeMouse.png")},
	"Ghost": {"image": preload("res://Sprites/Items/Ghost/Ghost1.png"), "type": GameManager.Ghost, "mouseIcon":preload("res://Sprites/Mouse Items Sprites/GhostMouse.png") },
	"Mirror": {"image": preload("res://Sprites/Items/MirrorShot/mirrorShot.png"), "type": GameManager.Mirror, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/mirrorshotMouse.png")},
	"NoAim": {"image": preload("res://Sprites/Items/No Aim/no aim.png"), "type": GameManager.NoAim, "mouseIcon":preload("res://Sprites/Mouse Items Sprites/noAimMouse.png") },
	"Box": {"image": preload("res://Sprites/Items/Box/Box.png"), "type": GameManager.Box, "mouseIcon": preload("res://Sprites/Mouse Items Sprites/BoxMouse.png")}
	
	#"Cart": {"image": preload("res://Sprites/Items Image/Kart.png"), "type": GameManager.Cart},
	#"CandyVan": {"image": preload("res://Sprites/Items Image/CandyGolf.png"), "type": GameManager.CandyVan},
	#"Tnt": {"image": preload("res://Sprites/Items Image/Tnt.png"), "type": GameManager.Tnt},
	#"BoxingGlove": {"image": preload("res://Sprites/Items Image/BoxingGlove.png"), "type": GameManager.BoxinGlove},
	#"BlackHole": {"image": preload("res://Sprites/Items Image/BlackHole.png"), "type": GameManager.BlackHole},
	#"Bomb": {"image": preload("res://Sprites/Items Image/Bomb.png"), "type": GameManager.Bomb},
	#"PositionChange": {"image": preload("res://Sprites/Items Image/Change_position1.png"), "type": GameManager.PositionChange},
	#"Chew": {"image": preload("res://Sprites/Items Image/Chew.png"), "type": GameManager.Chew},
	#"Dumbbell": {"image": preload("res://Sprites/Items Image/dumbbell.png"), "type": GameManager.Dumbbell},
	#"Bounceless": {"image": preload("res://Sprites/Items Image/Bounceless.png"), "type": GameManager.Bounceless},
	#"Snake": {"image": preload("res://Sprites/Items Image/snake.png"), "type": GameManager.Snake},
	#"Zigzag": {"image": preload("res://Sprites/Items Image/ZigZag.png"), "type": GameManager.Zigzag},
	#"Bush": {"image": preload("res://Sprites/Items Image/bush.png"), "type": GameManager.Bush},
	#"Incognito": {"image": preload("res://Sprites/Items Image/Incognito.png"), "type": GameManager.Incognito},
	#"Grenade": {"image": preload("res://Sprites/Items/Grenade/Grenade.png"), "type": GameManager.Grenade},
	#"Ghost": {"image": preload("res://Sprites/Items/Ghost/Ghost1.png"), "type": GameManager.Ghost},
	#"Mirror": {"image": preload("res://Sprites/Items/MirrorShot/mirrorShot.png"), "type": GameManager.Mirror},
	#"NoAim": {"image": preload("res://Sprites/Items/No Aim/no aim.png"), "type": GameManager.NoAim},
	#"Box": {"image": preload("res://Sprites/Items/Box/Box.png"), "type": GameManager.Box}

}

var rng = RandomNumberGenerator.new()
var itemType
var itemImage
var mouseIcon

func _assign():
	show()
	var n = rng.randi_range(0, 1000) % items.size()
	var item_key = items.keys()[n]
	itemType = items[item_key]["type"]
	itemImage = items[item_key]["image"]
	mouseIcon = items[item_key]["mouseIcon"]
	$".".texture_normal = itemImage

func _disable():
	hide()

func _on_pressed():
	print(get_name() + " pressed")
	GameManager.Give_Item(itemType)
	GameManager.Give_Icon(mouseIcon)
	GameManager._change_player()
	_disable()
