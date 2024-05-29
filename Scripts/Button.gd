extends TextureButton

enum Item {Cart, CandyVan, Tnt, BoxingGlove, BlackHole, Bomb, PositionChange, Chew}

var cartIcon = preload("res://Sprites/Items Image/Kart.png")
var candyVanIcon = preload("res://Sprites/Items Image/CandyGolf.png")
var tntIcon = preload("res://Sprites/Items Image/Tnt.png")
var boxingGloveIcon = preload("res://Sprites/Items Image/BoxingGlove.png")
var blackHoleIcon = preload("res://Sprites/Items Image/BlackHole.png")
var bombIcon = preload("res://Sprites/Items Image/Bomb.png")
var positionChangeIcon = preload("res://Sprites/Items Image/Change_position1.png")
var chewIcon = preload("res://Sprites/Items Image/Chew.png")

var itemList : Array
var rng = RandomNumberGenerator.new()
var itemType : Item
var itemImage


func _assign():
	show()
	var n = rng.randi_range(0,7)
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
	
	
	GameManager._change_player()
	_disable()
