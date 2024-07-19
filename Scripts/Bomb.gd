extends Area2D

var _object_list = []
@onready var audio = $AudioStreamPlayer

func _ready():
	$AnimationPlayer.play("Explosion")

func _on_body_entered(body):
		if body.is_in_group("Destructible_Object"):
			_object_list.append(body)

func _on_area_entered(area):
		if area.is_in_group("Destructible_Object"):
			_object_list.append(area)

func _eliminate_objects():
	for i in _object_list:
		audio.playing = true
		i.queue_free()

func _destroy():
	queue_free()
