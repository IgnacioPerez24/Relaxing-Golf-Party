extends Node2D

@onready var audio = $AudioStreamPlayer
@onready var animation = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	animation.play("idle")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_area_2d_body_entered(body):
	if body is Ball:
		animation.play("explosion")
		if !body.grenade_mode:
			body._remove_all_pin_joints()
			await get_tree().create_timer(0.1).timeout
			body.trail.visible = true
			body.finish_position = position
			body._round_end()
			await get_tree().create_timer(0.1).timeout
			body._disable()
			var player_entered = body.player
			body._shoot_number = 10
			GameManager._win_player_list.append(player_entered)
			GameManager._change_player()
		else:
			for o in $Area2D.get_overlapping_bodies():
				if o is Ball:
					var force = (o.global_position - global_position).normalized()
					force *= 200
					o.apply_central_impulse(force)
		audio.playing = true
		


func destroy():
	queue_free()
