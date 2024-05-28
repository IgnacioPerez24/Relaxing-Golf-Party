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
		body._disable()
		GameManager._lost_player_list.append(body.player)
		print(body.name + " Entered the Black Hole")
	
