extends Node2D

func _ready() -> void:
	SaveManager.save_file["chips"][LevelManager.last_level_id] = LevelManager.Chips.duplicate()
	SaveManager.save_file["beaten_levels"][LevelManager.last_level_id] = true
	SaveManager.save()
