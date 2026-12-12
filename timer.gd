extends Label

func _physics_process(delta: float) -> void:
	text = LevelManager.format_time(LevelManager.timer_ms)
