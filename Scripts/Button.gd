extends TextureButton

enum Item {Cart, CandyVan, Tnt, BoxingGlove, BlackHole, Bomb, PositionChange, Chew, 
Dumbbell, Bounceless, Snake, Zigzag, Bush, Incognito, Grenade, Ghost, Mirror, NoAim, Box}

var cartIcon = preload("res://Sprites/Items Image/Kart.png")
var candyVanIcon = preload("res://Sprites/Items Image/CandyGolf.png")
var tntIcon = preload("res://Sprites/Items Image/Tnt.png")
var boxingGloveIcon = preload("res://Sprites/Items Image/BoxingGlove.png")
var blackHoleIcon = preload("res://Sprites/Items Image/BlackHole.png")
var bombIcon = preload("res://Sprites/Items Image/Bomb.png")
var positionChangeIcon = preload("res://Sprites/Items Image/Change_position1.png")
var chewIcon = preload("res://Sprites/Items Image/Chew.png")
var dumbbellIcon = preload("res://Sprites/Items Image/dumbbell.png")
var bouncelessIcon = preload("res://Sprites/Items Image/Bounceless.png")
var snakeIcon = preload("res://Sprites/Items Image/snake.png")
var zigzagIcon = preload("res://Sprites/Items Image/ZigZag.png")
var bushIcon = preload("res://Sprites/Items Image/bush.png")
var IncognitoIcon = preload("res://Sprites/Items Image/Incognito.png")
var BoxIcon = preload("res://Sprites/Items/Box/Box.png")
var GhostIcon = preload("res://Sprites/Items/Ghost/Ghost1.png")
var GrenadeIcon = preload("res://Sprites/Items/Grenade/Grenade.png")
var MirrorIcon = preload("res://Sprites/Items/MirrorShot/mirrorShot.png")
var NoAimIcon = preload("res://Sprites/Items/No Aim/no aim.png")

var itemList : Array
var rng = RandomNumberGenerator.new()
var itemType : Item
var itemImage


func _assign():
	show()
	var n = rng.randi_range(0,18)
	match n:
		0:
			itemType = Item.Cart
			itemImage = cartIcon
		1:
			itemType = Item.CandyVan
			itemImage = candyVanIcon
		2:
			itemType = Item.Tnt
			itemImage = tntIcon
		3:
			itemType = Item.BoxingGlove
			itemImage = boxingGloveIcon
		4:
			itemType = Item.BlackHole
			itemImage = blackHoleIcon
		5:
			itemType = Item.Bomb
			itemImage = bombIcon
		6:
			itemType = Item.PositionChange
			itemImage = positionChangeIcon
		7:
			itemType = Item.Chew
			itemImage = chewIcon
		8: 
			itemType = Item.Dumbbell
			itemImage = dumbbellIcon
		9:
			itemType = Item.Bounceless
			itemImage = bouncelessIcon
		10:
			itemType = Item.Snake
			itemImage = snakeIcon
		11: 
			itemType = Item.Zigzag
			itemImage = zigzagIcon
		12:
			itemType = Item.Bush
			itemImage = bushIcon
		13:
			itemType = Item.Incognito
			itemImage = IncognitoIcon
		14:
			itemType = Item.Grenade
			itemImage = GrenadeIcon
		15:
			itemType = Item.Ghost
			itemImage = GhostIcon
		16:
			itemType = Item.Mirror
			itemImage = MirrorIcon
		17:
			itemType = Item.NoAim
			itemImage = NoAimIcon
		18:
			itemType = Item.Box
			itemImage = BoxIcon
		
	$".".texture_normal = itemImage

func _disable():
	hide()
	
func _on_pressed():
	print(get_name() + " pressed")
	match itemType:
		Item.Cart:
			GameManager.Give_Item(GameManager.Cart)
		Item.CandyVan:
			GameManager.Give_Item(GameManager.CandyVan)
		Item.Tnt:
			GameManager.Give_Item(GameManager.Tnt)
		Item.BoxingGlove:
			GameManager.Give_Item(GameManager.BoxinGlove)
		Item.BlackHole:
			GameManager.Give_Item(GameManager.BlackHole)
		Item.Bomb:
			GameManager.Give_Item(GameManager.Bomb)
		Item.PositionChange:
			GameManager.Give_Item(GameManager.PositionChange)
		Item.Chew:
			GameManager.Give_Item(GameManager.Chew)
		Item.Dumbbell:
			GameManager.Give_Item(GameManager.Dumbbell)
		Item.Bounceless:
			GameManager.Give_Item(GameManager.Bounceless)
		Item.Snake:
			GameManager.Give_Item(GameManager.Snake)
		Item.Zigzag:
			GameManager.Give_Item(GameManager.Zigzag)
		Item.Bush:
			GameManager.Give_Item(GameManager.Bush)
		Item.Incognito:
			GameManager.Give_Item(GameManager.Incognito)
		Item.Grenade:
			GameManager.Give_Item(GameManager.Grenade)
		Item.Ghost:
			GameManager.Give_Item(GameManager.Ghost)
		Item.Mirror:
			GameManager.Give_Item(GameManager.Mirror)
		Item.NoAim:
			GameManager.Give_Item(GameManager.NoAim)
		Item.Box:
			GameManager.Give_Item(GameManager.Box)
	
	
	GameManager._change_player()
	_disable()
