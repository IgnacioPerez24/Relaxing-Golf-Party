extends Camera2D

var shake_amount: float = 0
var default_offset: Vector2 = Vector2()

@onready var timer: Timer = $Timer
@onready var tween: Tween = create_tween()

var default_zoom: Vector2

func _ready():
	set_process(true)
	GameManager.camera = self
	randomize()
	default_offset = offset
	default_zoom = zoom

func _process(_delta: float):
	offset = Vector2(randf_range(-1, 1) * shake_amount, randf_range(-1, 1) * shake_amount)

func shake(time: float, amount: float):
	timer.wait_time = time
	shake_amount = amount
	set_process(true)
	timer.start()

func _on_timer_timeout() -> void:
	set_process(false)
	tween.tween_property(self, "offset", default_offset, 0.5)
	shake_amount = 0

func _zoom_to_position(_position_to_zoom):
	pass
