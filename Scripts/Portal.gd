extends Node2D
class_name Portal

enum Type {Default, Blue, Orange}

@export var color : Type = Type.Default

@onready var animation = $AnimationPlayer
@onready var area = $Area2D

var other_portal
var check_colisions : bool = true
var ball_entered = false
var teleporting = false

func _ready():
	await get_tree().create_timer(1).timeout
	color = Type.Blue
	set_process(true)


func _process(delta):
	if other_portal == null:
		find_other_portal()


func update_animation():
	match color:
		Type.Blue:
			animation.play("blue_idle")
		Type.Orange:
			animation.play("orange_idle")


func find_other_portal() -> bool:
	
	var root = get_tree().root 
	var has_find : bool = false
	for node in get_parent().get_children():
		if node is Portal and node!= self:
			if node.other_portal == null :
				other_portal = node
				other_portal.other_portal = self
				if node.color == Type.Default and color == Type.Blue:
					node.color = Type.Orange
					update_animation()
					other_portal.update_animation()
					return true
				elif node.color == Type.Blue:
					color = Type.Orange
					update_animation()
					other_portal.update_animation()
					return true
				elif node.color == Type.Default and color == Type.Default:
					print("ambos son Default")
					color = Type.Blue
					node.color = Type.Orange
					update_animation()
					other_portal.update_animation()
					return true
	return false


func change_other_portal_layer_to(state):
	other_portal.area.set_collision_layer_value(1, state)
	other_portal.area.set_collision_mask_value(1, state)




func _on_area_2d_body_exited(body):
	if body is Ball:
		ball_entered = false
		other_portal.ball_entered = false
		check_colisions = true
		teleporting = false


func _on_area_2d_body_entered(body):
	if body is Ball and not ball_entered and check_colisions and not teleporting:
		other_portal.ball_entered = true
		body.global_position = other_portal.global_position
		ball_entered = true
		check_colisions = false
		teleporting = true
		await get_tree().create_timer(1).timeout
		teleporting = false
