extends Timer

func _timeout():
	stop()
	
	var first_time: bool = !FileAccess.file_exists(SaveManager.SAVE_PATH)
	
	if first_time:
		LoadManager.start_loading("res://adjust_volume.tscn")
		return
	
	LoadManager.start_loading("res://menu.tscn")

func _ready() -> void:
	timeout.connect(_timeout)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("jump"): _timeout()
