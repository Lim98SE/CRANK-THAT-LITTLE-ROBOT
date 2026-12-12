extends Node2D

func _ready() -> void:
	SaveManager.load_save()
	
	SaveManager.save_file["chips"][LevelManager.last_level_id] = LevelManager.Chips.duplicate()
	SaveManager.save_file["beaten_levels"][LevelManager.last_level_id] = true
	
	if LevelManager.last_level_id != 2:
		SaveManager.save_file["visited_levels"][LevelManager.last_level_id + 1] = true
	
	if LevelManager.timer_ms < SaveManager.save_file["records"][LevelManager.last_level_id]:
		SaveManager.save_file["records"][LevelManager.last_level_id] = LevelManager.timer_ms
		$Chips.is_record = true
		
	SaveManager.save()
