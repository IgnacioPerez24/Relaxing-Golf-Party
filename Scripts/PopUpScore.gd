extends Label

var tween

func _ready():
	tween = get_tree().create_tween()
	
func _process(delta):
	pass
func start(Size: Vector2, pos: Vector2, direction: int = 12 ,label_text: String = "+1") -> void:
	size = Size
	text = label_text
	
	tween.interpolate_property(self, "rect_position", pos, Vector2(pos.x, pos.y + distance * direction), 0.3 Tween.TRANS_CUBIC, Tween.EASE_OUT))
