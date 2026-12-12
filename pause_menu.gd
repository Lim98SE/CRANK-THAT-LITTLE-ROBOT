extends CanvasLayer

func _ready() -> void:
	hide()
	
	%Unpause.pressed.connect(_unpause)
	%Restart.pressed.connect(_restart)
	%Menu.pressed.connect(_menu)

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"): get_tree().paused = !get_tree().paused
	
	visible = get_tree().paused

func _unpause(): get_tree().paused = false
func _restart(): _unpause(); LoadManager.start_loading(LevelManager.Levels[LevelManager.current_id])
func _menu(): _unpause(); LoadManager.start_loading("res://menu.tscn")
