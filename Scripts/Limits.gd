extends Area2D
@onready var animation = $AnimationPlayer

var object_inside = false

func _ready():
	GameManager.protected_areas.append(self)
	$AnimatedSprite2D.modulate.a = 0

func _process(delta):
	if GameManager.actual_phase == GameManager.GamePhaseEnum.GameEditModeOn:
		$AnimatedSprite2D.modulate.a = 0.5
	else:
		$AnimatedSprite2D.modulate.a = 0

func _on_body_entered(body):
	if body.is_in_group("Destructible_Object"):
		object_inside = true
		body.queue_free()
		
		print(str(object_inside) + " is inside")
	
func _on_area_entered(area):
	if area.is_in_group("Destructible_Object"):
		object_inside = true
		area.get_parent().queue_free()
		print(str(object_inside) + " is inside")

func has_objects_inside() -> bool:
	if object_inside :
		animation.play("Item_deleted")
		#for obj in object_inside:
			#obj.queue_free()
		#object_inside = []
		print("object deleted")
		object_inside = false
		return true
	else:
		return false
