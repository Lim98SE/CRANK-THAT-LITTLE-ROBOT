extends Sprite2D

@export var invert: bool = false

func _physics_process(delta: float) -> void:
	if invert:
		global_rotation = lerp_angle(global_rotation, remap(1 - CrankManager.crank_float, 0, 1, -PI, PI), 0.05)
	
	else:
		global_rotation = lerp_angle(global_rotation, remap(CrankManager.crank_float, 0, 1, -PI, PI), 0.05)
