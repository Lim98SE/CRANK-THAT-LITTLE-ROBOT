extends Sprite2D

var timer: float = 0
const timer_max: float = 1.3
var target_angle: float = 0

@export var direction: int = 1

func _physics_process(delta: float) -> void:
	timer -= delta
	
	if timer <= 0:
		timer = timer_max
		target_angle += (PI / 2) * float(direction)
	
	global_rotation = lerp_angle(global_rotation, target_angle, 0.02)
