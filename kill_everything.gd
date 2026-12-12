extends Button

func _pressed() -> void:
	SaveManager.save_file = SaveManager.default_save_file.duplicate()
	SaveManager.save()
	LoadManager.start_loading("res://settings.tscn")
