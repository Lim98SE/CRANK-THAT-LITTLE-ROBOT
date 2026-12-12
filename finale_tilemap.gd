extends TileMapLayer

func _physics_process(delta: float) -> void:
	global_position.x -= 32 * delta
	
	if (global_position.x < -16):
		global_position.x += 16
