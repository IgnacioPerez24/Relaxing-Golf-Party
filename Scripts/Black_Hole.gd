extends Area2D

@onready var animation = $AnimationPlayer
@onready var audio = $AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

func _on_body_entered(body):
	if body is Ball:
		audio.playing = true
		animation.play("Grabbed")
		body.finish = true
		body._round_end()
		await get_tree().create_timer(0.1).timeout
		body._disable()
		GameManager._lost_player_list.append(body.player)
		print(body.name + " Entered the Black Hole")

func destroy():
	queue_free()
