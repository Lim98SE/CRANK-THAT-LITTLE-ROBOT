extends Node2D

func _physics_process(delta: float) -> void:
	global_rotation_degrees = lerpf(40, -40, CrankManager.crank_float)
