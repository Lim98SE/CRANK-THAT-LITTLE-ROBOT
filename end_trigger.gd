extends Area2D

@export_file("*.tscn", "*.scn") var target: String

func _body_enter(body: Node2D):
	if body is not Player: return
	
	body.process_mode = Node.PROCESS_MODE_DISABLED
	LoadManager.start_loading(target)
	
	LevelManager.timer_running = false

func _ready() -> void:
	body_entered.connect(_body_enter)
