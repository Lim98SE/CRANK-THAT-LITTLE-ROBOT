extends Label

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"): LoadManager.start_loading("res://menu.tscn")
