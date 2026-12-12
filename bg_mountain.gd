extends Sprite2D

var timer: float = 0
const timer_max: float = 1.3
var target_pos: float = 0

@export var direction: int = 1

func _physics_process(delta: float) -> void:
	timer -= delta
	
	if timer <= 0:
		timer = timer_max
		target_pos += 8 * float(direction)
	
	region_rect.position.x = lerpf(region_rect.position.x, target_pos, 0.05)
