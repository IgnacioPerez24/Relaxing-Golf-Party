extends Area2D
@onready var audio = $AudioStreamPlayer

func _physics_process(delta):
	if $AnimatedSprite2D.frame >= 6:
		queue_free()


func _on_body_entered(body):
	if body is Ball:
		
		print(body.name + "entered")
		for o in get_overlapping_bodies():
			var force = (o.global_position - global_position).normalized()
			force *= 200
			o.apply_central_impulse(force)
		audio.playing = true
		$AnimatedSprite2D.play("Explosion")
	
