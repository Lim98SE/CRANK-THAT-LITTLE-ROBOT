extends Timer

func _timeout():
	stop()
	LoadManager.start_loading("res://menu.tscn")

func _ready() -> void:
	timeout.connect(_timeout)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("jump"): _timeout()
