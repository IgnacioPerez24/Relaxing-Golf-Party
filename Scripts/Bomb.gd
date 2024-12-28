extends Area2D

var body_object_list = []
var area_object_list = []

@onready var audio = $AudioStreamPlayer

func _ready():
	$AnimationPlayer.play("Explosion")
	await get_tree().create_timer(0.8).timeout 
	audio.playing = true

func _on_body_entered(body):
		if body.is_in_group("Destructible_Object"):
			body_object_list.append(body)

func _on_area_entered(area):
		if area.is_in_group("Destructible_Object"):
			area_object_list.append(area)

func _eliminate_objects():
	for i in area_object_list:
		i.get_parent().queue_free()
	for i in body_object_list:
		i.queue_free()

func _destroy():
	queue_free()
