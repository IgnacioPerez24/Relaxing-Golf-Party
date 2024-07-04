extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$AnimatedSprite2D.play("default")


func _on_body_entered(body):
	if body is Ball:
		body.finish = true
		body._round_end()
		await get_tree().create_timer(0.1).timeout
		body._disable()
		body._shoot_number = 100
		GameManager._win_player_list.append(body.player)
		print(body.name + " Entered the Black Hole")
		queue_free()
	
