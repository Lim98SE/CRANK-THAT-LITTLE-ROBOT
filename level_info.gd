extends VBoxContainer

func _ready() -> void:
	%LevelNumber.text = "EXPERIMENT %s" % (get_tree().current_scene.level_index + 1)
	%LevelName.text = get_tree().current_scene.level_name
	
	if SaveManager.save_file["beaten_levels"][get_tree().current_scene.level_index] == true:
		%Timer.show()
	
	else: %Timer.hide()

func _process(delta: float) -> void:
	%Timer.text = LevelManager.format_time(LevelManager.timer_ms)
